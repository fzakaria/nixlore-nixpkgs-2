From: "jameswryan" <jameswryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 14 Apr 2023 23:23:14 +0000
Message-ID: <225743.c1509387431@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1509387431
X-GitHub-Login: jameswryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My laptop (HP Spectre x360 16-f10323dx) camera is not working.
There is a hardware shutter that is (I think) managed by the firmware. 
I'm not sure if it disconnects the camera or not, but all of the following information was taken with the shutter open.

[ipu6-camera-not-working@hp-spectre-x360-16-f10323dx]$ uname -a
```
Linux hp-spectre-x360-16-f10323dx 6.2.10 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr  6 10:12:48 UTC 2023 x86_64 GNU/Linux
```

[ipu6-camera-not-working@hp-spectre-x360-16-f10323dx]$ nixos-version
```
23.05.20230412.fe2ecaf (Stoat)
```

[ipu6-camera-not-working@hp-spectre-x360-16-f10323dx]$ lsmod | grep -Ei "int3472|ipu"
```
intel_skl_int3472_tps68470    20480  0
regmap_i2c             16384  1 intel_skl_int3472_tps68470
intel_skl_int3472_discrete    16384  0
i2c_core              131072  17 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_
designware_core,drm_kms_helper,intel_hid,i2c_algo_bit,intel_skl_int3472_tps68470,hi556,dr
m_display_helper,i2c_smbus,i2c_i801,i2c_hid_acpi,i915,regmap_i2c,drm
mfd_core               20480  5 intel_pmc_bxt,rtsx_pci,intel_skl_int3472_tps68470,hid_sen
sor_hub,intel_lpss
```
[ipu6-camera-not-working@hp-spectre-x360-16-f10323dx]$ dmesg | grep -Ei "int3472|ipu"
```
[65372.547156]  ac97_bus snd_pcm_dmaengine snd_hda_intel snd_intel_dspcfg drm_buddy snd_intel_sdw_acpi ttm snd_hda_codec cmdlinepart btusb drm_display_helper spi_nor btrtl snd_hda_core btbcm iTCO_wdt btintel intel_pmc_bxt msr hid_generic cec btmtk libarc4 bluetooth mei_hdcp mei_pxp snd_hwdep iwlwifi mtd processor_thermal_device_pci drm_kms_helper watchdog x86_pkg_temp_thermal snd_pcm intel_powerclamp nls_iso8859_1 processor_thermal_device nls_cp437 hi556 coretemp processor_thermal_rfim crc32_pclmul snd_timer pmt_telemetry v4l2_fwnode intel_ish_ipc polyval_clmulni pmt_class intel_gtt vfat ucsi_acpi polyval_generic 8250_dw i2c_designware_platform i2c_designware_core intel_rapl_msr wmi_bmof gf128mul ghash_clmulni_intel rapl intel_cstate intel_uncore typec_ucsi intel_lpss_pci intel_skl_int3472_tps68470 cfg80211 agpgart ecdh_generic tps68470_regulator intel_lpss fat intel_ishtp mei_me snd typec processor_thermal_mbox igen6_edac v4l2_async i2c_algo_bit clk_tps68470 i2c_hid_acpi spi_intel_pci ecc
[65372.547263]  i2c_i801 syscopyarea idma64 processor_thermal_rapl video mei spi_intel soundcore sysfillrect i2c_smbus rfkill i2c_hid crc16 regmap_i2c 8250_pci virt_dma edac_core intel_vsec sysimgblt intel_rapl_common roles thermal fan videodev int3403_thermal intel_hid mc battery int3400_thermal int340x_thermal_zone ac wmi intel_skl_int3472_discrete tiny_power_button hid sparse_keymap intel_pmc_core pinctrl_tigerlake acpi_thermal_rel soc_button_array acpi_pad acpi_tad evdev button mac_hid serio_raw ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat nf_tables sch_fq_codel nfnetlink ctr loop cpufreq_powersave tun tap macvlan bridge stp llc kvm_intel kvm irqbypass drm fuse backlight deflate i2c_core efi_pstore configfs efivarfs dmi_sysfs ip_tables x_tables dm_crypt cbc encrypted_keys trusted asn1_encoder tee input_leds led_class btrfs dm_mod dax rtsx_pci_sdmmc atkbd xhci_pci tpm_crb
```

[ipu6-camera-not-working@hp-spectre-x360-16-f10323dx]$  grep -A4 '(CAM' dsdt.dsl
```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
```
