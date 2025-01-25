From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 25 Jan 2025 11:38:37 +0000
Message-ID: <225743.c2613937158@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2613937158
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having the same problem and on during my search stumbled over this repo: https://github.com/intel/usbio-drivers It is mentioned here: https://bugzilla.redhat.com/show_bug.cgi?id=2332997#c6 is as well but I don't know how to apply this in order to test it.
> 
>     * device: `Dell Latitude 7450`
> 
>     * uname -a: `Linux capricorn 6.12.10 #1-NixOS SMP PREEMPT_DYNAMIC Fri Jan 17 12:41:00 UTC 2025 x86_64 GNU/Linux`
> 
>     * nixos-version: `4.11.20250118.6a3ae7a (Vicuna)`


I removed the NixOS option from my system and the errors went away and I'm seeing now just the following.
The camera still doesn't work but suspend and hibernation started to work!

```
~ ❯ lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       143360  0
v4l2_fwnode            32768  1 intel_ipu6_isys
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  2 intel_ipu6_isys,uvcvideo
videobuf2_common       94208  6 videobuf2_vmalloc,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_dma_sg,videobuf2_memops
v4l2_async             32768  2 v4l2_fwnode,intel_ipu6_isys
videodev              393216  6 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,uvcvideo
mc                     90112  8 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_common
intel_ipu6             90112  1 intel_ipu6_isys
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```

```
sudo dmesg | grep -Ei "int3472|ipu"
[    0.004864] ACPI: SSDT 0x0000000051FDA000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[   24.776891] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   24.780213] int3472-discrete INT3472:0c: INT3472 seems to have no dependents.
[   24.888302] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   24.888924] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   24.898599] intel-ipu6 0000:00:05.0: FW version: 20230925
[   24.900406] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   24.951813] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   25.004773] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   25.004783] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[  197.335435]  snd_sof_utils snd_hda_ext_core ff_memless snd_soc_acpi_intel_match snd_aloop soundwire_generic_allocation snd_soc_acpi intel_ishtp_hid v4l2loopback(O) soundwire_bus snd_hda_codec_generic dell_pc mousedev hid_multitouch mac80211 snd_hda_scodec_component snd_ctl_led platform_profile snd_soc_core xe intel_ipu6_isys intel_uncore_frequency snd_compress intel_uncore_frequency_common ptp v4l2_fwnode ac97_bus spi_pxa2xx_platform pps_core videobuf2_dma_sg snd_pcm_dmaengine x86_pkg_temp_thermal dw_dmac libarc4 videobuf2_memops dw_dmac_core videobuf2_v4l2 intel_powerclamp spi_pxa2xx_core 8250_dw videobuf2_common snd_hda_intel snd_intel_dspcfg coretemp v4l2_async cmdlinepart crct10dif_pclmul snd_intel_sdw_acpi crc32_pclmul iTCO_wdt polyval_clmulni videodev mei_wdt mei_gsc_proxy snd_hda_codec spi_nor polyval_generic intel_pmc_bxt snd_hda_scodec_cs35l41_spi loop ghash_clmulni_intel mc mtd watchdog regmap_spi tun iwlwifi snd_hda_core snd_hda_scodec_cs35l41_i2c processor_thermal_device_pci intel_rapl_msr rapl
[  197.335549]  snd_hda_scodec_cs35l41 tap processor_thermal_device drm_gpuvm snd_hwdep snd_hda_cs_dsp_ctls macvlan drm_exec intel_cstate tpm_crb processor_thermal_wt_hint ucsi_acpi dell_wmi dell_rbtn dell_laptop cfg80211 intel_uncore dell_wmi_ddv dell_wmi_sysman dell_smm_hwmon psmouse firmware_attributes_class typec_ucsi bridge snd_pcm intel_ipu6 snd_soc_cs_amp_lib processor_thermal_rfim gpu_sched i2c_i801 processor_thermal_rapl intel_ish_ipc mei_me typec igen6_edac dell_smbios intel_rapl_common intel_lpss_pci tpm_tis snd_soc_cs35l41_lib intel_ishtp stp intel_lpss processor_thermal_wt_req dcdbas llc cs_dsp processor_thermal_power_floor spi_intel_pci snd_timer idma64 i2c_mux drm_suballoc_helper dell_wmi_descriptor wmi_bmof mei rfkill snd spi_intel tiny_power_button 8250_pci intel_vpu i2c_smbus virt_dma drm_ttm_helper tpm_tis_core processor_thermal_mbox edac_core ipu_bridge roles vboxnetflt(O) button soundcore battery vboxnetadp(O) serial_multi_instantiate intel_skl_int3472_tps68470 i2c_hid_acpi i2c_hid tps68470_regulator
[  197.335629]  soc_button_array int3403_thermal int340x_thermal_zone dptf_pch_fivr clk_tps68470 intel_pmc_core intel_vsec int3400_thermal acpi_tad pmt_telemetry intel_skl_int3472_discrete acpi_thermal_rel intel_hid intel_skl_int3472_common pmt_class pinctrl_meteorlake acpi_pad sparse_keymap vboxdrv(O) evdev ac mac_hid serio_raw kvm_intel kvm sg fuse configfs efi_pstore nfnetlink zram 842_decompress 842_compress lz4hc_compress lz4_compress efivarfs dmi_sysfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core libaescfb ecdh_generic ecc usb_storage scsi_mod scsi_common hid_generic usbhid hid input_leds led_class atkbd libps2 vivaldi_fmap sha512_ssse3 nvme sha256_ssse3 xhci_pci sha1_ssse3 aesni_intel xhci_hcd gf128mul nvme_core crypto_simd cryptd nvme_auth i8042 rtc_cmos serio af_packet btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq i915 i2c_algo_bit drm_buddy video wmi backlight ttm intel_gtt drm_display_helper cec thunderbolt dm_snapshot dm_bufio dm_mod
[  197.336094]  snd_sof_utils snd_hda_ext_core ff_memless snd_soc_acpi_intel_match snd_aloop soundwire_generic_allocation snd_soc_acpi intel_ishtp_hid v4l2loopback(O) soundwire_bus snd_hda_codec_generic dell_pc mousedev hid_multitouch mac80211 snd_hda_scodec_component snd_ctl_led platform_profile snd_soc_core xe intel_ipu6_isys intel_uncore_frequency snd_compress intel_uncore_frequency_common ptp v4l2_fwnode ac97_bus spi_pxa2xx_platform pps_core videobuf2_dma_sg snd_pcm_dmaengine x86_pkg_temp_thermal dw_dmac libarc4 videobuf2_memops dw_dmac_core videobuf2_v4l2 intel_powerclamp spi_pxa2xx_core 8250_dw videobuf2_common snd_hda_intel snd_intel_dspcfg coretemp v4l2_async cmdlinepart crct10dif_pclmul snd_intel_sdw_acpi crc32_pclmul iTCO_wdt polyval_clmulni videodev mei_wdt mei_gsc_proxy snd_hda_codec spi_nor polyval_generic intel_pmc_bxt snd_hda_scodec_cs35l41_spi loop ghash_clmulni_intel mc mtd watchdog regmap_spi tun iwlwifi snd_hda_core snd_hda_scodec_cs35l41_i2c processor_thermal_device_pci intel_rapl_msr rapl
[  197.336135]  snd_hda_scodec_cs35l41 tap processor_thermal_device drm_gpuvm snd_hwdep snd_hda_cs_dsp_ctls macvlan drm_exec intel_cstate tpm_crb processor_thermal_wt_hint ucsi_acpi dell_wmi dell_rbtn dell_laptop cfg80211 intel_uncore dell_wmi_ddv dell_wmi_sysman dell_smm_hwmon psmouse firmware_attributes_class typec_ucsi bridge snd_pcm intel_ipu6 snd_soc_cs_amp_lib processor_thermal_rfim gpu_sched i2c_i801 processor_thermal_rapl intel_ish_ipc mei_me typec igen6_edac dell_smbios intel_rapl_common intel_lpss_pci tpm_tis snd_soc_cs35l41_lib intel_ishtp stp intel_lpss processor_thermal_wt_req dcdbas llc cs_dsp processor_thermal_power_floor spi_intel_pci snd_timer idma64 i2c_mux drm_suballoc_helper dell_wmi_descriptor wmi_bmof mei rfkill snd spi_intel tiny_power_button 8250_pci intel_vpu i2c_smbus virt_dma drm_ttm_helper tpm_tis_core processor_thermal_mbox edac_core ipu_bridge roles vboxnetflt(O) button soundcore battery vboxnetadp(O) serial_multi_instantiate intel_skl_int3472_tps68470 i2c_hid_acpi i2c_hid tps68470_regulator
[  197.336180]  soc_button_array int3403_thermal int340x_thermal_zone dptf_pch_fivr clk_tps68470 intel_pmc_core intel_vsec int3400_thermal acpi_tad pmt_telemetry intel_skl_int3472_discrete acpi_thermal_rel intel_hid intel_skl_int3472_common pmt_class pinctrl_meteorlake acpi_pad sparse_keymap vboxdrv(O) evdev ac mac_hid serio_raw kvm_intel kvm sg fuse configfs efi_pstore nfnetlink zram 842_decompress 842_compress lz4hc_compress lz4_compress efivarfs dmi_sysfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core libaescfb ecdh_generic ecc usb_storage scsi_mod scsi_common hid_generic usbhid hid input_leds led_class atkbd libps2 vivaldi_fmap sha512_ssse3 nvme sha256_ssse3 xhci_pci sha1_ssse3 aesni_intel xhci_hcd gf128mul nvme_core crypto_simd cryptd nvme_auth i8042 rtc_cmos serio af_packet btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq i915 i2c_algo_bit drm_buddy video wmi backlight ttm intel_gtt drm_display_helper cec thunderbolt dm_snapshot dm_bufio dm_mod
[  197.397771] intel-ipu6 0000:00:05.0: IPU6 in secure mode
```
