From: "oberth-effect" <oberth-effect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 12 Jan 2025 20:58:09 +0000
Message-ID: <225743.c2585913965@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2585913965
X-GitHub-Login: oberth-effect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting failure
Camera shows black image

Device: `Lenovo X1 Carbon Gen12 21KC-CTO01WW` 
- `uname -a` 
```
Linux snowflakeX1 6.12.9 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jan  9 12:33:55 UTC 2025 x86_64 GNU/Linux
```
- `nixos-version`
```
25.05.20250101.dirty (Warbler)
```
- `lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_psys       118784  0
intel_ipu6_isys       143360  0
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
v4l2_fwnode            32768  2 intel_ipu6_isys,ov08x40
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov08x40
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
videodev              397312  8 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov08x40
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov08x40
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```
- `dmesg | grep -Ei "int3472|ipu"`
```
[    0.005836] ACPI: SSDT 0x000000004E12A000 0000F9 (v02 LENOVO IpuSsdt  00001000 INTL 20210930)

[    4.183389] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[    4.183421] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
# ^^^ the two lines above ^^^ are repeated very frequently

[    4.283292] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    4.283784] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    4.293569] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.297699] intel-ipu6 0000:00:05.0: Found supported sensor OVTI08F4:00
[    4.297743] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    4.298922] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    4.336053] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    4.383796] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    4.383807] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[    4.620594] Modules linked in: mousedev(+) ipt_rpfilter mac80211(+) intel_ipu6_psys(O+) snd_ctl_led(+) snd_sof xe snd_sof_utils xt_pkttype snd_hda_ext_core snd_soc_acpi_intel_match soundwire_generic_allocation snd_soc_acpi xt_LOG soundwire_bus nf_log_syslog intel_uncore_frequency intel_uncore_frequency_common xt_tcpudp r8153_ecm x86_pkg_temp_thermal nft_compat cdc_ether ptp snd_soc_core usbnet pps_core libarc4 snd_compress ac97_bus intel_ipu6_isys snd_pcm_dmaengine intel_powerclamp coretemp videobuf2_dma_sg videobuf2_memops crct10dif_pclmul crc32_pclmul snd_hda_intel videobuf2_v4l2 polyval_clmulni snd_intel_dspcfg polyval_generic videobuf2_common snd_intel_sdw_acpi processor_thermal_device_pci ghash_clmulni_intel snd_hda_codec sha512_ssse3 processor_thermal_device mhi_wwan_mbim iTCO_wdt mhi_wwan_ctrl sha256_ssse3 iwlwifi wwan processor_thermal_wt_hint sha1_ssse3 snd_hda_core processor_thermal_rfim nf_tables nls_iso8859_1 intel_pmc_bxt processor_thermal_rapl mei_gsc_proxy aesni_intel intel_rapl_msr drm_gpuvm btusb
[    4.620642]  watchdog nls_cp437 gf128mul spi_nor crypto_simd intel_rapl_common drm_exec snd_hwdep intel_ish_ipc(+) btrtl vfat cryptd libcrc32c sch_fq_codel mtd btintel intel_lpss_pci(+) tpm_crb rapl ucsi_acpi fat intel_cstate intel_uncore psmouse typec_ucsi gpu_sched i2c_i801 btbcm processor_thermal_wt_req i2c_hid_acpi r8152 rtc_cmos intel_lpss thinkpad_acpi snd_pcm intel_ishtp igen6_edac drm_suballoc_helper intel_ipu6 typec processor_thermal_power_floor mei_me i2c_mux btmtk nvram mhi_pci_generic think_lmi(+) spi_intel_pci i2c_hid idma64 mii cfg80211 tiny_power_button libphy firmware_attributes_class wmi_bmof mhi platform_profile mei intel_skl_int3472_tps68470 intel_vpu snd_timer tps68470_regulator spi_intel i2c_smbus drm_ttm_helper 8250_pci virt_dma edac_core ipu_bridge processor_thermal_mbox thermal roles snd clk_tps68470 int3403_thermal soundcore fan button soc_button_array battery ac hid int340x_thermal_zone ov08x40 v4l2loopback(O) bluetooth intel_pmc_core v4l2_fwnode v4l2_async intel_vsec int3400_thermal
[    4.620707]  intel_skl_int3472_discrete pmt_telemetry evdev acpi_thermal_rel intel_skl_int3472_common tpm_tis pmt_class intel_hid acpi_tad videodev tpm_tis_core pinctrl_meteorlake acpi_pad sparse_keymap input_leds mac_hid serio_raw rfkill mc led_class loop tun tap macvlan bridge stp llc kvm_intel kvm fuse configfs efi_pstore nfnetlink efivarfs tpm libaescfb ecdh_generic ecc rng_core dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 xhci_pci thunderbolt atkbd nvme libps2 vivaldi_fmap xhci_hcd nvme_core crc32c_intel nvme_auth i8042 serio dm_mod dax i915 i2c_algo_bit drm_buddy video wmi ttm intel_gtt drm_display_helper cec
[    4.620810]  ipu6_psys_probe+0x388/0x4c0 [intel_ipu6_psys]
[    4.620823]  ? __pfx_ipu6_psys_probe+0x10/0x10 [intel_ipu6_psys]
[    4.620862]  ? __pfx_ipu6_psys_aux_driver_init+0x10/0x10 [intel_ipu6_psys]
[    4.623063] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[    4.624244] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[    4.629165] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[    4.678764] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
```
- `grep -A4 '(CAM' dsdt.dsl`
```
            Device (CAM0)
            {
                Name (_HID, "INT3471")  // _HID: Hardware ID
                Name (_CID, "INT3471")  // _CID: Compatible ID
                Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
--
            Device (CAM1)
            {
                Name (_HID, "INT3474")  // _HID: Hardware ID
                Name (_CID, "INT3474")  // _CID: Compatible ID
                Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
```
- `journalctl -u v4l2-relayd-ipu6.service` - showing frequent restarts with repeated blocks of:
```
led 12 21:33:26 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:26 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.927] CamHAL[ERR] readlink sysName /sys/dev/char/0:0 failed ret -1.
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.964] CamHAL[INF] aiqb file name AR0234_TGL_10bits.aiqb
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.968] CamHAL[ERR] Stream config is not supported. format:V4L2_PIX_FMT_NV12 (1920x1080)
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.968] CamHAL[ERR] @configure, analyzeStream failed
led 12 21:33:31 snowflakeX1 v4l2-relayd-ipu6-start[1387]: [01-12 21:33:26.968] CamHAL[ERR] failed to config streams.
led 12 21:33:31 snowflakeX1 systemd[1]: v4l2-relayd-ipu6.service: Deactivated successfully.
```
- configuration.nix
```nix
  hardware.ipu6 = {
	enable = true;
	platform = "ipu6epmtl";
  };
```
