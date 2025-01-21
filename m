From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 21 Jan 2025 20:56:01 +0000
Message-ID: <225743.c2605720963@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2605720963
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem and on during my search stumbled over this repo:
https://github.com/intel/usbio-drivers
It is mentioned here: https://bugzilla.redhat.com/show_bug.cgi?id=2332997#c6 is as well but I don't know how to apply this in order to test it.

- device: `Dell Latitude 7450`
- uname -a: `Linux capricorn 6.12.10 #1-NixOS SMP PREEMPT_DYNAMIC Fri Jan 17 12:41:00 UTC 2025 x86_64 GNU/Linux`
- nixos-version: `4.11.20250118.6a3ae7a (Vicuna)`
- lsmod | grep -Ei "int3472|ipu"

  ```
  intel_ipu6_psys       118784  0
  intel_ipu6_isys       143360  0
  videobuf2_dma_sg       24576  1 intel_ipu6_isys
  videobuf2_v4l2         40960  1 intel_ipu6_isys
  videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
  intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
  ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
  intel_skl_int3472_tps68470    20480  0
  v4l2_fwnode            32768  2 hi556,intel_ipu6_isys
  v4l2_async             32768  3 v4l2_fwnode,hi556,intel_ipu6_isys
  videodev              393216  7 v4l2_async,v4l2_fwnode,hi556,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys
  mc                     90112  6 v4l2_async,videodev,hi556,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common
  intel_skl_int3472_discrete    28672  0
  intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
  led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
  ```

- dmesg | grep -Ei "int3472|ipu"

  ```
  [    0.006348] ACPI: SSDT 0x0000000051FDA000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
  [    1.656606] acpi INT3472:06: hash matches
  [    9.793105] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.793495] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.803329] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
  [    9.806986] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.807008] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.811742] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.811765] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.818174] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.818187] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.823874] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.823896] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.840053] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.840091] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.851261] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.851280] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.860528] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.860654] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.867144] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.867168] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.875027] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.875053] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.880397] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.880434] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.886307] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.886330] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.892418] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.892439] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.902146] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.902263] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.908696] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
  [    9.908850] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
  [    9.914816] intel-ipu6 0000:00:05.0: FW version: 20230925
  [    9.929805] intel-ipu6 0000:00:05.0: Found supported sensor INT3537:00
  [    9.929912] intel-ipu6 0000:00:05.0: Connected 1 cameras
  [    9.931420] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
  [    9.935158] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.935190] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [    9.969362] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
  [    9.974962] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [    9.974985] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.001649] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.001811] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.003650] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.003718] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.024331] intel-ipu6 0000:00:05.0: CSE authenticate_run done
  [   10.024343] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
  [   10.045067] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.045120] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.072318] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.072331] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.288081] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.288184] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.304465] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.304497] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.361295] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.361356] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.389246] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.389302] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.423773] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.423817] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.476566] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.476779] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.548186] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.548217] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.847804] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.847844] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   10.890931] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   10.890981] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   11.454272] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   11.454310] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   11.511003] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   11.511760] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   11.589380] Modules linked in: mac80211(+) intel_ipu6_psys(O+) v4l2loopback(O) snd_sof_utils hid_sensor_custom(+) snd_ctl_led snd_hda_ext_core snd_soc_acpi_intel_match snd_hda_codec_realtek(+) soundwire_generic_allocation snd_soc_acpi soundwire_bus snd_hda_codec_generic loop tun hid_sensor_hub snd_hda_scodec_component ptp intel_uncore_frequency snd_soc_core pps_core tap libarc4 intel_uncore_frequency_common macvlan snd_compress x86_pkg_temp_thermal ac97_bus bridge intel_powerclamp snd_pcm_dmaengine hid_generic cmdlinepart stp spi_pxa2xx_platform(+) coretemp intel_ipu6_isys llc snd_hda_intel spi_nor dw_dmac crct10dif_pclmul videobuf2_dma_sg snd_intel_dspcfg crc32_pclmul dw_dmac_core videobuf2_memops vboxnetflt(O) snd_intel_sdw_acpi videobuf2_v4l2 btusb mtd spi_pxa2xx_core intel_ishtp_hid polyval_clmulni videobuf2_common polyval_generic snd_hda_codec btrtl snd_hda_scodec_cs35l41_spi iwlwifi btintel nls_iso8859_1 ghash_clmulni_intel 8250_dw(+) snd_hda_core vboxnetadp(O) regmap_spi iTCO_wdt nls_cp437 btbcm
  [   11.589442]  processor_thermal_device_pci snd_hda_scodec_cs35l41_i2c mousedev snd_hwdep intel_pmc_bxt mei_wdt processor_thermal_device vfat btmtk dell_wmi tpm_crb rapl processor_thermal_wt_hint bluetooth crc16 fat intel_rapl_msr watchdog mei_gsc_proxy dell_rbtn xe intel_cstate dell_laptop(+) cfg80211 intel_uncore dell_smm_hwmon dell_wmi_ddv psmouse processor_thermal_rfim snd_hda_scodec_cs35l41 snd_pcm processor_thermal_rapl i2c_i801 intel_rapl_common drm_gpuvm intel_ish_ipc snd_hda_cs_dsp_ctls ucsi_acpi snd_soc_cs_amp_lib processor_thermal_wt_req spi_intel_pci intel_ishtp snd_soc_cs35l41_lib typec_ucsi dell_wmi_sysman(+) intel_ipu6 snd_timer drm_exec processor_thermal_power_floor dell_smbios i2c_mux intel_lpss_pci vboxdrv(O) firmware_attributes_class dcdbas intel_lpss dell_wmi_descriptor wmi_bmof cs_dsp tiny_power_button i2c_smbus spi_intel igen6_edac tpm_tis hi556(O) idma64 mei_me gpu_sched snd i2c_hid_acpi processor_thermal_mbox typec 8250_pci i2c_hid rfkill drm_suballoc_helper intel_vpu virt_dma edac_core
  [   11.589493]  drm_ttm_helper tpm_tis_core ipu_bridge roles mei battery soundcore int3403_thermal button hid soc_button_array intel_skl_int3472_tps68470 v4l2_fwnode int340x_thermal_zone v4l2_async serial_multi_instantiate tps68470_regulator intel_pmc_core clk_tps68470 dptf_pch_fivr videodev mc intel_vsec intel_hid pmt_telemetry int3400_thermal intel_skl_int3472_discrete acpi_pad sparse_keymap acpi_thermal_rel kvm_intel intel_skl_int3472_common pmt_class pinctrl_meteorlake acpi_tad ac evdev mac_hid serio_raw kvm sg scsi_mod scsi_common fuse efi_pstore configfs nfnetlink zram 842_decompress 842_compress lz4hc_compress lz4_compress efivarfs dmi_sysfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core libaescfb ecdh_generic ecc input_leds led_class atkbd sha512_ssse3 libps2 vivaldi_fmap sha256_ssse3 xhci_pci sha1_ssse3 aesni_intel nvme xhci_hcd gf128mul crypto_simd cryptd nvme_core nvme_auth i8042 rtc_cmos serio af_packet btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel
  [   11.589631]  ipu6_psys_probe+0x321/0x640 [intel_ipu6_psys]
  [   11.589645]  ? __pfx_ipu6_psys_probe+0x10/0x10 [intel_ipu6_psys]
  [   11.589691]  ? __pfx_ipu6_psys_aux_driver_init+0x10/0x10 [intel_ipu6_psys]
  [   11.830697] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   11.830728] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   11.848268] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   11.848342] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   12.384858] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   12.384998] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   12.420250] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   12.420310] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   22.659850] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [   22.659888] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [   22.660031] platform INT3472:01: deferred probe pending: int3472-discrete: Failed to get GPIO
  [ 3413.815991] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3413.816038] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3414.541154] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3414.541199] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3414.544004] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3414.544320] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3414.546646] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3414.546728] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3414.636890] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3414.636924] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3414.638695] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3414.638733] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3421.671683] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3421.671732] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3421.674068] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3421.674114] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3421.675987] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3421.676017] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 3421.768369] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 3421.768406] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 5036.479687] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 5036.479730] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 5036.482421] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 5036.482459] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 5036.484215] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
  [ 5036.484245] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
  [ 5036.575128] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not wor
  ```
- grep -A4 '(CAM' dsdt.dsl # output of this please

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
