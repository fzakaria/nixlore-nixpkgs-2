From: "snregales" <snregales@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 08 Oct 2025 10:13:00 +0000
Message-ID: <225743.c3380803191@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3380803191
X-GitHub-Login: snregales
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# reporting failure

device: dell xps 9640
```shell
❯ uname -a
Linux dell-xps-9640 6.12.51 #1-NixOS SMP PREEMPT_DYNAMIC Mon Oct  6 09:17:53 UTC 2025 x86_64 GNU/Linux
```
```shell
❯ nixos-version
25.11.20251007.c9b6fb7 (Xantusia)
```
```shell
❯ lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       139264  0
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       98304  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
v4l2_fwnode            32768  2 ivsc_csi,intel_ipu6_isys
v4l2_async             32768  3 v4l2_fwnode,ivsc_csi,intel_ipu6_isys
videodev              397312  5 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ivsc_csi,intel_ipu6_isys
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,ivsc_csi,intel_ipu6_isys,videobuf2_common
intel_ipu6             94208  1 intel_ipu6_isys
ipu_bridge             24576  3 intel_ipu6,ivsc_csi,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
led_class              20480  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```
```shell
❯ sudo dmesg | grep -Ei "int3472|ipu"
[sudo] password for snregales:
[    0.005069] ACPI: SSDT 0x0000000061FDE000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[    4.448501] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.458816] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.463787] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.472380] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.476581] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.486135] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.495990] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.502863] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.506908] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.512613] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.522767] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.541960] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.546687] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.598199] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.599494] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.603725] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.631356] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.663108] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.671254] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.674131] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.729497] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.750490] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.751505] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.785826] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.806558] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.858258] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.861044] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.891019] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.897764] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.898234] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.910456] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.912431] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.913303] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    4.913735] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    4.920672] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.921558] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.922264] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.926216] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.926626] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    4.937421] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.938821] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.939175] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    4.944440] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.963916] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    4.964497] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    4.969727] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.070466] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.070677] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.074968] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.075966] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.076167] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.080989] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.167658] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.167975] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.172529] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.220067] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.220339] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.223398] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.255021] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.257061] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.259958] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.277417] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.277843] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.281704] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.299075] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.299245] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.303029] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.310903] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    5.316877] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.320038] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.348089] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.352539] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.355995] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.381725] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.382275] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.385510] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.392062] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.397032] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.421813] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.424627] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.688877] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.692585] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.708838] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.711624] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.849148] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    5.851884] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.960419] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   15.976186] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.996374] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   15.999140] intel-ipu6 0000:00:05.0: FW version: 20230925
[   16.000137] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   16.002816] intel-ipu6 0000:00:05.0: FW version: 20230925
[   16.003125] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   16.005795] intel-ipu6 0000:00:05.0: FW version: 20230925
[   16.021662] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   16.024668] intel-ipu6 0000:00:05.0: FW version: 20230925
[   16.025323] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02C1:00
[   16.025370] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   16.026436] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   16.062813] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   16.109377] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   16.109387] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[ 3937.481440] Modules linked in: snd_seq_dummy snd_hrtimer snd_seq snd_seq_device rfcomm msr xt_MASQUERndwire_intel soundwire_cadence snd_sof_intel_hda_common snd_soc_hdac_hda snd_sof_intel_hda_mlink snd_sof_intel_hda snd_sof_pci snd_sof_xtensa_dsp snd_sof hid_sensor_custom_intel_hinge ip6t_rpfilter intel_ipu6_isys snd_sof_utils snd_hda_ext_core snd_soc_acpi_intel_match ipt_rpfilter soundwire_generic_allocation hid_sensor_als videobuf2_dma_sg snd_soc_acpi hid_sensor_trigger videobuf2_memops soundwire_bus
[ 3937.481548]  ghash_clmulni_intel mei_gsc_proxy crc32c_generic processor_thermal_rfim spi_nor snd_pcm watchdog sha512_ssse3 dell_pc gpio_ljca veth rtsx_pci_sdmmc processor_thermal_rapl i2c_ljca hid_multitouch intel_ish_ipc sha256_ssse3 platform_profile spi_ljca ucsi_acpi mousedev usbhid snd_ctl_led hid_generic cfg80211 mtd intel_rapl_msr crc16 mmc_core dell_laptop usb_ljca sha1_ssse3 intel_rapl_common aesni_intel i2c_i801 uinput intel_ishtp typec_ucsi intel_ipu6 processor_thermal_wt_req mei_me snd_timer tpm_crb igen6_edac dell_wmi i2c_smbus gf128mul processor_thermal_power_floor spi_intel_pci nvidia(PO) crypto_simd intel_lpss_pci dell_smbios cryptd intel_lpss rapl intel_cstate psmouse intel_uncore dell_smm_hwmon tpm_tis tiny_power_button roles idma64 dcdbas dell_wmi_sysman dell_wmi_ddv firmware_attributes_class dell_wmi_descriptor wmi_bmof nvidia_wmi_ec_backlight rtsx_pci mei spi_intel snd 8250_pci i2c_mux virt_dma intel_vpu soundcore rfkill edac_core ipu_bridge processor_thermal_mbox tpm_tis_core typec i2c_hid_acpi
[ 3937.481606]  i2c_hid battery button intel_skl_int3472_tps68470 tps68470_regulator hid clk_tps68470 rtc_cmos intel_pmc_core int3403_thermal int340x_thermal_zone intel_skl_int3472_discrete mei_vsc_hw acpi_tad intel_vsec loop pinctrl_meteorlake input_leds intel_skl_int3472_common pmt_telemetry evdev led_class int3400_thermal intel_hid pmt_class acpi_thermal_rel acpi_pad sparse_keymap mac_hid ac serio_raw kvm_intel nfsd kvm auth_rpcgss nfs_acl lockd grace nfs_localio irqbypass br_netfilter bridge sunrpc stp fuse llc efi_pstore configfs nfnetlink efivarfs tpm libaescfb ecdh_generic ecc rng_core dmi_sysfs autofs4 nvme nvme_core nvme_auth ahci libahci libata scsi_mod scsi_common thunderbolt atkbd xhci_pci libps2 vivaldi_fmap xhci_hcd crc32c_intel vmd i8042 serio zfs(PO) spl(O) xe drm_ttm_helper gpu_sched drm_suballoc_helper drm_gpuvm drm_exec i915 i2c_algo_bit drm_buddy video wmi ttm intel_gtt drm_display_helper cec dm_mod dax
[ 3944.200298] intel-ipu6 0000:00:05.0: IPU6 in secure mode
```
```shell
❯ grep -A4 '(CAM' dsdt.dsl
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
