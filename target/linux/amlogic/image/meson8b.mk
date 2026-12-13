
define Device/Default
  FILESYSTEMS := ext4
  IMAGES := emmc.img$(if $(CONFIG_TARGET_IMAGES_GZIP),.gz)
  DEVICE_DTS_DIR := $(DTS_DIR)/amlogic
  KERNEL_DEPENDS = $$(wildcard $(DEVICE_DTS_DIR)/$$(DEVICE_DTS).dts)
  KERNEL_LOADADDR := 0x01080000
  KERNEL_NAME := Image
  KERNEL := kernel-bin | uImage none
  PROFILES = Default $$(DEVICE_NAME)
endef

define Device/thunder-onecloud
  DEVICE_DTS := meson8b-onecloud
  DEVICE_TITLE := Thunder OneCloud
  KERNEL_LOADADDR := 0x00208000
  IMAGE/emmc.img := boot-script | emmc-common $$(DEVICE_NAME)
  IMAGE/emmc.img.gz := $$(IMAGE/emmc.img) | gzip
endef
TARGET_DEVICES += thunder-onecloud

# Xunlei Zhuanqianbao gen1 (WS1408): S805, 256MB RAM, 128MB raw NAND,
# 100M RMII ethernet, TF slot. Phase 1 boots from TF card only;
# internal NAND is not touched. "emmc-common" is reused purely as the
# generic FAT-boot-partition + ext4-rootfs image builder despite the
# name; the resulting sdcard.img is written to a TF card, not eMMC.
define Device/thunder-ws1408
  DEVICE_DTS := meson8b-ws1408
  DEVICE_TITLE := Xunlei WS1408 (Zhuanqianbao gen1)
  KERNEL_LOADADDR := 0x00208000
  IMAGES := sdcard.img.gz
  IMAGE/sdcard.img := boot-script ws1408 | emmc-common $$(DEVICE_NAME)
  IMAGE/sdcard.img.gz := $$(IMAGE/sdcard.img) | gzip
endef
TARGET_DEVICES += thunder-ws1408
