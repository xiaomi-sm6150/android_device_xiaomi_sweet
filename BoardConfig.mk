#
# Copyright (C) 2021-2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm6150-common
include device/xiaomi/sm6150-common/BoardConfigCommon.mk

DEVICE_PATH := device/xiaomi/sweet

# Assert
TARGET_OTA_ASSERT_DEVICE := sweet,sweetin

# Audio
$(call soong_config_set,qtiaudio,feature_ultrasound,true)
$(call soong_config_set,qtiaudio,feature_instance_id,true)

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/configs/hidl/manifest.xml

# Kernel: 6.1 (xiaomi-sm6150 android_kernel_xiaomi_sm6150,
# staging/seventeen-6.1), built from source with gki_defconfig plus the
# vendor/sweet.config fragment. Only sweet's DTB goes into the boot image;
# the dtbo is the 6.1 stub. The command line is the one the sweet 6.1 test
# boots ran with, minus their debug switches; ABL appends the UFS
# boot_devices and fstab_suffix.
TARGET_KERNEL_SOURCE := kernel/xiaomi/sm6150-6.1
TARGET_KERNEL_CONFIG := gki_defconfig vendor/sweet.config
TARGET_DTB_LIST_WILDCARD := vendor/qcom/sweet-sdmmagpie
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilts/dtbo-6.1.img
BOARD_KERNEL_SEPARATED_DTBO := false
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200n8 earlycon=msm_geni_serial,0x880000
BOARD_KERNEL_CMDLINE += androidboot.hardware=qcom androidboot.console=ttyMSM0
BOARD_KERNEL_CMDLINE += service_locator.enable=1 lpm_levels.sleep_disabled=1
BOARD_KERNEL_CMDLINE += loop.max_part=7 reboot=warm panic=5
BOARD_KERNEL_CMDLINE += firmware_class.path=/vendor/firmware,/vendor/firmware_mnt/image
BOARD_KERNEL_CMDLINE += fw_devlink=permissive deferred_probe_timeout=30
BOARD_KERNEL_CMDLINE += clk_ignore_unused pd_ignore_unused regulator_ignore_unused
BOARD_KERNEL_CMDLINE += irqchip.gicv3_pseudo_nmi=1
BOARD_KERNEL_CMDLINE += initcall_blacklist=simplefb_driver_init

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 134217728
BOARD_CACHEIMAGE_PARTITION_SIZE := 402653184
BOARD_DTBOIMG_PARTITION_SIZE := 33554432
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 134217728
BOARD_SUPER_PARTITION_SIZE := 9126805504

BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 9122611200 # (BOARD_SUPER_PARTITION_SIZE - 4194304) 4MiB overhead

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Screen density
TARGET_SCREEN_DENSITY := 440

# Vendor security patch level
VENDOR_SECURITY_PATCH := 2023-11-01

# Inherit from proprietary files
include vendor/xiaomi/sweet/BoardConfigVendor.mk

# MiuiCamera
-include vendor/miuicamera-sweet/BoardConfig.mk
