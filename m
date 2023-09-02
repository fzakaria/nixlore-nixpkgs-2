From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 02 Sep 2023 12:55:55 +0000
Message-ID: <225743.c1703825829@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1703825829
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/252221 applied, I got this far on a 6.5.0 kernel (Thinkpad X1 Carbon Gen 11):

```
root@x1:~|⇒  uname -a
Linux x1 6.5.0 #1-NixOS SMP PREEMPT_DYNAMIC Sun Aug 27 21:49:51 UTC 2023 x86_64 GNU/Linux
root@x1:~|⇒  lsmod | grep -Ei "int3472|ipu"


intel_ipu6_isys       151552  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       77824  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       110592  0
intel_ipu6            118784  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 intel_ipu6_isys,ov2740
v4l2_async             28672  3 v4l2_fwnode,intel_ipu6_isys,ov2740
intel_skl_int3472_discrete    28672  1
videodev              356352  7 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov2740
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov2740
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
firmware_class         53248  18 btrtl,nxp_nci,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,mei_vsc,intel_ipu6_isys,btintel,btbcm,iwlwifi,btusb,i915,intel_ipu6_psys,cfg80211,drm
root@x1:~|⇒  dmesg | grep -Ei "int3472|ipu"

[    0.010131] ACPI: SSDT 0x000000005C8F4000 000150 (v02 LENOVO IpuSsdt  00001000 INTL 20200717)
[   17.710889] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   17.711072] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.711086] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.711088] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   17.711142] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.711145] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.711146] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.726862] intel-ipu6 0000:00:05.0: IPC reset done
[   17.726864] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.747661] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.751770] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.751786] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.751788] intel-ipu6 0000:00:05.0: mapped as: 0x000000009e819bf7
[   17.751833] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.751835] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.751837] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.753649] intel-ipu6 0000:00:05.0: IPC reset done
[   17.753650] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.773944] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.775072] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.775084] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.775085] intel-ipu6 0000:00:05.0: mapped as: 0x0000000091e18f09
[   17.775124] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.775125] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.775125] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.777482] intel-ipu6 0000:00:05.0: IPC reset done
[   17.777501] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.818685] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.836064] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.836084] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.836085] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   17.838936] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.838941] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.838943] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.840752] intel-ipu6 0000:00:05.0: IPC reset done
[   17.840755] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.863402] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.883434] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.883447] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.883448] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   17.883490] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.883493] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.883494] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.885618] intel-ipu6 0000:00:05.0: IPC reset done
[   17.885620] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.908546] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.940267] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.940283] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.940284] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   17.940370] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.940372] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.940373] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.943840] intel-ipu6 0000:00:05.0: IPC reset done
[   17.943844] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.967126] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.970583] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.970606] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.970607] intel-ipu6 0000:00:05.0: mapped as: 0x000000009e819bf7
[   17.970653] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.970655] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.970656] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.972479] intel-ipu6 0000:00:05.0: IPC reset done
[   17.972482] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   17.990160] intel-ipu6 0000:00:05.0: FW version: 20220510
[   17.991608] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   17.991624] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   17.991625] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   17.991665] intel-ipu6 0000:00:05.0: IPU in secure mode
[   17.991667] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   17.991668] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   17.993490] intel-ipu6 0000:00:05.0: IPC reset done
[   17.993491] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.013942] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.019808] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.019822] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.019823] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   18.019861] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.019862] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.019863] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.021694] intel-ipu6 0000:00:05.0: IPC reset done
[   18.021695] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.037500] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.040593] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.040614] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.040615] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   18.040658] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.040659] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.040660] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.044490] intel-ipu6 0000:00:05.0: IPC reset done
[   18.044493] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.063225] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.068424] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.068446] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.068447] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   18.068490] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.068491] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.068492] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.070598] intel-ipu6 0000:00:05.0: IPC reset done
[   18.070600] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.091435] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.096282] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.096301] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.096303] intel-ipu6 0000:00:05.0: mapped as: 0x000000009e819bf7
[   18.096337] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.096339] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.096340] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.099382] intel-ipu6 0000:00:05.0: IPC reset done
[   18.099384] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.121041] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.128104] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.128129] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.128130] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   18.128181] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.128182] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.128184] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.130168] intel-ipu6 0000:00:05.0: IPC reset done
[   18.130170] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.150511] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.160137] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.160156] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.160157] intel-ipu6 0000:00:05.0: mapped as: 0x000000005938b216
[   18.160195] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.160196] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.160197] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.162042] intel-ipu6 0000:00:05.0: IPC reset done
[   18.162044] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.176645] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.178065] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.178076] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.178077] intel-ipu6 0000:00:05.0: mapped as: 0x000000009e819bf7
[   18.178163] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.178166] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.178168] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.179981] intel-ipu6 0000:00:05.0: IPC reset done
[   18.179982] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.195902] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.210880] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[   18.210895] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   18.210897] intel-ipu6 0000:00:05.0: mapped as: 0x0000000091e18f09
[   18.211031] intel-ipu6 0000:00:05.0: IPU in secure mode
[   18.211032] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   18.211034] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   18.212856] intel-ipu6 0000:00:05.0: IPC reset done
[   18.212857] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   18.229596] intel-ipu6 0000:00:05.0: FW version: 20220510
[   18.230878] intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01
[   18.230958] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   18.232020] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   18.241158] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   18.244586] INT3472:06-clk already disabled
[   18.244687] Modules linked in: snd_soc_acpi_intel_match snd_soc_acpi soundwire_generic_allocation soundwire_bus i915(+) iwlmvm(+) snd_soc_core intel_uncore_frequency intel_uncore_frequency_common intel_tcc_cooling x86_pkg_temp_thermal intel_powerclamp hid_multitouch intel_ipu6_isys(O) coretemp snd_compress ac97_bus crc32_pclmul snd_pcm_dmaengine hid_generic polyval_clmulni mac80211 snd_hda_intel polyval_generic gf128mul drm_buddy snd_intel_dspcfg snd_intel_sdw_acpi iTCO_wdt ttm spi_nor ghash_clmulni_intel intel_pmc_bxt snd_hda_codec btusb drm_display_helper mtd watchdog videobuf2_dma_contig btrtl videobuf2_memops videobuf2_v4l2 think_lmi(+) ptp pmt_telemetry btbcm rapl pps_core mei_pxp mei_hdcp spi_ljca(O) i2c_ljca(O) gpio_ljca(O) pmt_class libarc4 intel_rapl_msr firmware_attributes_class wmi_bmof btintel intel_cstate videobuf2_common cec btmtk thinkpad_acpi intel_uncore intel_ipu6_psys(O) psmouse snd_hda_core drm_kms_helper nvram snd_hwdep bluetooth nxp_nci_i2c snd_pcm nxp_nci intel_gtt ledtrig_audio mei_vsc(O)
[   18.244728]  iwlwifi nci snd_timer platform_profile nls_iso8859_1 agpgart i2c_i801 nfc iosm snd nls_cp437 intel_ish_ipc(+) i2c_algo_bit intel_lpss_pci ecdh_generic intel_ishtp i2c_hid_acpi spi_intel_pci intel_lpss ecc i2c_hid processor_thermal_device_pci vfat video fat cfg80211 mei_me ljca(O) thunderbolt(+) wwan idma64 crc16 intel_ipu6(O) spi_intel i2c_smbus virt_dma soundcore 8250_pci intel_vsec mei thermal rfkill hid processor_thermal_device ov2740(O) ac int3403_thermal soc_button_array battery intel_skl_int3472_tps68470 processor_thermal_rfim v4l2_fwnode tps68470_regulator processor_thermal_mbox tiny_power_button ucsi_acpi v4l2_async clk_tps68470 processor_thermal_rapl typec_ucsi intel_rapl_common typec intel_skl_int3472_discrete int340x_thermal_zone intel_pmc_core acpi_pad fan roles intel_hid int3400_thermal button acpi_thermal_rel wmi pinctrl_tigerlake acpi_tad sparse_keymap evdev mac_hid serio_raw sch_cake ctr v4l2loopback(O) videodev mc loop xt_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 br_netfilter
[   18.244961] INT3472:06-clk already unprepared
[   18.244967] Modules linked in: snd_soc_acpi_intel_match snd_soc_acpi soundwire_generic_allocation soundwire_bus i915(+) iwlmvm(+) snd_soc_core intel_uncore_frequency intel_uncore_frequency_common intel_tcc_cooling x86_pkg_temp_thermal intel_powerclamp hid_multitouch intel_ipu6_isys(O) coretemp snd_compress ac97_bus crc32_pclmul snd_pcm_dmaengine hid_generic polyval_clmulni mac80211 snd_hda_intel polyval_generic gf128mul drm_buddy snd_intel_dspcfg snd_intel_sdw_acpi iTCO_wdt ttm spi_nor ghash_clmulni_intel intel_pmc_bxt snd_hda_codec btusb drm_display_helper mtd watchdog videobuf2_dma_contig btrtl videobuf2_memops videobuf2_v4l2 think_lmi(+) ptp pmt_telemetry btbcm rapl pps_core mei_pxp mei_hdcp spi_ljca(O) i2c_ljca(O) gpio_ljca(O) pmt_class libarc4 intel_rapl_msr firmware_attributes_class wmi_bmof btintel intel_cstate videobuf2_common cec btmtk thinkpad_acpi intel_uncore intel_ipu6_psys(O) psmouse snd_hda_core drm_kms_helper nvram snd_hwdep bluetooth nxp_nci_i2c snd_pcm nxp_nci intel_gtt ledtrig_audio mei_vsc(O)
[   18.244993]  iwlwifi nci snd_timer platform_profile nls_iso8859_1 agpgart i2c_i801 nfc iosm snd nls_cp437 intel_ish_ipc(+) i2c_algo_bit intel_lpss_pci ecdh_generic intel_ishtp i2c_hid_acpi spi_intel_pci intel_lpss ecc i2c_hid processor_thermal_device_pci vfat video fat cfg80211 mei_me ljca(O) thunderbolt(+) wwan idma64 crc16 intel_ipu6(O) spi_intel i2c_smbus virt_dma soundcore 8250_pci intel_vsec mei thermal rfkill hid processor_thermal_device ov2740(O) ac int3403_thermal soc_button_array battery intel_skl_int3472_tps68470 processor_thermal_rfim v4l2_fwnode tps68470_regulator processor_thermal_mbox tiny_power_button ucsi_acpi v4l2_async clk_tps68470 processor_thermal_rapl typec_ucsi intel_rapl_common typec intel_skl_int3472_discrete int340x_thermal_zone intel_pmc_core acpi_pad fan roles intel_hid int3400_thermal button acpi_thermal_rel wmi pinctrl_tigerlake acpi_tad sparse_keymap evdev mac_hid serio_raw sch_cake ctr v4l2loopback(O) videodev mc loop xt_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 br_netfilter
[   18.309425] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   18.309450] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   18.310477] intel-ipu6-isys intel-ipu6-isys0: bind ov2740 4-0036 nlanes is 2 port is 1
[   18.316160] intel-ipu6-isys intel-ipu6-isys0: All sensor registration completed.
[   18.319179] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   18.319359] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[   19.507872] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   19.507893] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   21.520929] intel-ipu6-isys intel-ipu6-isys0: Device release time out -16
[   21.521048] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521131] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521154] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521208] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521227] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521274] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521293] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521342] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521354] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521401] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521421] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521456] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521486] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521520] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521527] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521565] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521584] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521616] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521623] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521654] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521659] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521689] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521694] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521725] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521732] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521760] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521765] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521795] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521801] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521836] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521841] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521890] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521897] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521929] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521935] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.521969] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.521983] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.522018] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.522056] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[   21.522089] intel-ipu6-isys intel-ipu6-isys0: isys fw com open failed -5
[   21.552915] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[  125.563362] intel-ipu6-isys intel-ipu6-isys0: Format not found in mapping table.
[  125.590353] intel-ipu6-isys intel-ipu6-isys0: Format not found in mapping table.
[  125.617264] intel-ipu6-isys intel-ipu6-isys0: Format not found in mapping table.
[  125.644247] intel-ipu6-isys intel-ipu6-isys0: Format not found in mapping table.
[  125.671265] intel-ipu6-isys intel-ipu6-isys0: Format not found in mapping table.
```

The webcam works in Google meet (in Chromium) :tada: , but not Cheese.
