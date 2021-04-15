From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ath11k_pci` crashes on kernel `5.11.13`
Date: Thu, 15 Apr 2021 15:43:30 +0000
Message-ID: <119546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119546
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently, the wireless driver `ath11k` with support for Dell XPS15 9500 appears to be broken. The hardware is:
```shell
$ lspci -nn | grep Qual
6d:00.0 Network controller [0280]: Qualcomm QCA6390 Wireless Network Adapter [AX500-DBS (2x2)] [17cb:1101] (rev 01)
```
Relevant section from `lshw`:
```shell
                description: Wireless interface
                physical id: 0
                bus info: pci@0000:6d:00.0
                logical name: wlp109s0
                version: 01
                serial: ce:77:91:b4:f9:2e
                width: 64 bits
                clock: 33MHz
                capabilities: pm msi pciexpress bus_master cap_list ethernet physical wireless
                configuration: broadcast=yes driver=ath11k_pci driverversion=5.11.13 firmware=N/A latency=0 link=no multicast=yes wireless=IEEE 802.11
                resources: irq:188 memory:b4200000-b42fffff
```
**To Reproduce**
Steps to reproduce the behavior:
1. ... ensure `ath11k_pci`, `ath11k`, `cfg80211` and `mac80211` are not loaded
2. ... `sudo modprobe ath11k_pci` to load the driver
3. ... observe the error with `dmesg -w`

**Expected behavior**

The driver should not crash and connection with an access point should be possible.

**Logs**
```shell
 [ins] ★ ➜ lsmod | grep ath11k
ath11k_pci             28672  0
ath11k                294912  1 ath11k_pci
mac80211              819200  1 ath11k
cfg80211              831488  2 ath11k,mac80211
qmi_helpers            32768  1 ath11k
mhi                    73728  2 ath11k_pci,qrtr_mhi
```
```
[  294.484262] cfg80211: Loading compiled-in X.509 certificates for regulatory database
[  294.484384] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[  294.530254] ath11k_pci 0000:6d:00.0: WARNING: ath11k PCI support is experimental!
[  294.530350] ath11k_pci 0000:6d:00.0: BAR 0: assigned [mem 0xb4200000-0xb42fffff 64bit]
[  294.585876] mhi mhi0: Requested to power ON
[  294.585979] mhi mhi0: Power on setup success
[  294.971861] ath11k_pci 0000:6d:00.0: chip_id 0x0 chip_family 0xb board_id 0xff soc_id 0xffffffff
[  294.971864] ath11k_pci 0000:6d:00.0: fw_version 0x101c06cc fw_build_timestamp 2020-06-24 19:50 fw_build_id
[  295.143781] ath11k_pci 0000:6d:00.0 wlp109s0: renamed from wlan0
[  302.961951] wlp109s0: authenticate with 3c:a6:2f:35:80:50
[  303.092709] ath11k_pci 0000:6d:00.0: firmware crashed: MHI_CB_SYS_ERROR
[  304.052950] ath11k_pci 0000:6d:00.0: failed to synchronize setup for vdev 0 start: -110
[  304.052954] ath11k_pci 0000:6d:00.0: failed to start vdev 0 addr 9c:b6:d0:3f:0e:54 on freq 5600: -110
[  304.052955] ath11k_pci 0000:6d:00.0: failed to delay vdev start: -110
[  304.052959] ath11k_pci 0000:6d:00.0: failed to send WMI_PEER_DELETE cmd
[  304.052960] ath11k_pci 0000:6d:00.0: failed to delete peer vdev_id 0 addr 3c:a6:2f:35:80:50 ret -108
[  304.052961] ath11k_pci 0000:6d:00.0: Failed to add station: 3c:a6:2f:35:80:50 for VDEV: 0
[  304.052997] wlp109s0: failed to insert STA entry for the AP (error -110)
[  304.053005] ------------[ cut here ]------------
[  304.053005] WARNING: CPU: 1 PID: 1727 at drivers/net/wireless/ath/ath11k/mac.c:5357 ath11k_mac_op_unassign_vif_chanctx+0x17e/0x1d0 [ath11k]
[  304.053013] Modules linked in: ath11k_pci ath11k mac80211 cfg80211 bnep michael_mic ax88179_178a usbnet mii snd_hda_codec_hdmi snd_hda_codec_realtek snd_hda_codec_generic bluetooth ecdh_generic ecc uvcvideo af_packet videobuf2_vmalloc videobuf2_memops videobuf2_v4l2 videobuf2_common xt_MASQUERADE videodev mc nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo joydev mousedev xt_addrtype br_netfilter hid_multitouch overlay qrtr_mhi hid_sensor_als hid_sensor_trigger industrialio_triggered_buffer kfifo_buf hid_sensor_iio_common industrialio hid_sensor_hub hid_generic intel_ishtp_loader intel_ishtp_hid iTCO_wdt intel_pmc_bxt ee1004 mei_hdcp watchdog i2c_designware_platform 8250_dw i2c_designware_core intel_rapl_msr dell_wmi_sysman dell_wmi ip6table_nat iptable_nat wmi_bmof intel_wmi_thunderbolt nf_nat snd_sof_pci snd_sof_intel_byt snd_sof_intel_ipc snd_sof_intel_hda_common snd_soc_hdac_hda snd_sof_xtensa_dsp snd_sof_intel_hda snd_sof snd_soc_skl xt_conntrack snd_soc_sst_ipc nf_conntrack
[  304.053042]  snd_soc_sst_dsp qrtr snd_hda_ext_core ns snd_soc_acpi_intel_match snd_soc_acpi nf_defrag_ipv6 nf_defrag_ipv4 snd_soc_core libcrc32c dell_laptop ledtrig_audio dell_smbios dell_wmi_descriptor ip6t_rpfilter snd_compress dcdbas qmi_helpers ac97_bus ipt_rpfilter dell_smm_hwmon snd_pcm_dmaengine ip6table_raw snd_hda_intel snd_intel_dspcfg iptable_raw i915 snd_hda_codec xt_pkttype snd_hda_core evdev nf_log_ipv6 nls_iso8859_1 x86_pkg_temp_thermal intel_powerclamp nls_cp437 snd_hwdep nf_log_ipv4 coretemp nouveau crc32_pclmul nf_log_common ghash_clmulni_intel cmdlinepart vfat deflate snd_pcm mac_hid rapl xt_LOG intel_spi_pci intel_spi efi_pstore intel_cstate cec mxm_wmi xt_tcpudp intel_uncore fat psmouse serio_raw spi_nor pstore snd_timer drm_ttm_helper ip6table_filter ttm i2c_i801 rfkill mei_me intel_ish_ipc ip6_tables snd mhi mtd soundcore i2c_smbus libarc4 thunderbolt sch_fq_codel drm_kms_helper iptable_filter mei intel_ishtp processor_thermal_device intel_gtt
[  304.053074]  processor_thermal_rfim processor_thermal_mbox intel_lpss_pci processor_thermal_rapl i2c_algo_bit ucsi_acpi intel_lpss 8250_pci intel_rapl_common fb_sys_fops typec_ucsi idma64 msr syscopyarea intel_pch_thermal intel_soc_dts_iosf virt_dma sysfillrect ctr tpm_crb sysimgblt typec tpm_tis tpm_tis_core tiny_power_button i2c_hid int3403_thermal hid wmi battery button int340x_thermal_zone video pinctrl_cannonlake int3400_thermal acpi_thermal_rel intel_hid intel_pmc_core acpi_pad acpi_tad ac sparse_keymap loop cpufreq_powersave tun tap macvlan veth bridge stp llc acpi_call(O) kvm_intel kvm drm agpgart irqbypass fuse backlight i2c_core configfs efivarfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 dm_crypt cbc encrypted_keys trusted tpm rng_core input_leds led_class rtsx_pci_sdmmc xhci_pci xhci_pci_renesas mmc_core xhci_hcd atkbd libps2 usbcore crc32c_intel nvme aesni_intel nvme_core libaes crypto_simd cryptd rtsx_pci glue_helper t10_pi crc_t10dif
[  304.053109]  crct10dif_generic crct10dif_pclmul crct10dif_common usb_common i8042 rtc_cmos serio dm_snapshot dm_bufio dm_mod [last unloaded: cfg80211]
[  304.053113] CPU: 1 PID: 1727 Comm: wpa_supplicant Tainted: G        W  O      5.11.13 #1-NixOS
[  304.053115] Hardware name: Dell Inc. XPS 15 9500/0XWT2F, BIOS 1.7.1 03/29/2021
[  304.053116] RIP: 0010:ath11k_mac_op_unassign_vif_chanctx+0x17e/0x1d0 [ath11k]
[  304.053120] Code: 4c 89 ef 4c 89 e6 e8 61 4f 01 00 48 85 c0 0f 84 e4 fe ff ff 8b b3 d8 02 00 00 4c 89 e2 4c 89 f7 e8 17 53 01 00 e9 ce fe ff ff <0f> 0b e9 b0 fe ff ff 0f 0b e9 34 ff ff ff 41 bc 94 ff ff ff 8b 93
[  304.053122] RSP: 0018:ffffaabfc12479b0 EFLAGS: 00010246
[  304.053123] RAX: 0000000000000000 RBX: ffff8b6795ca94e0 RCX: 0000000000000000
[  304.053124] RDX: ffff8b6795fccec0 RSI: ffff8b6795ca94e0 RDI: ffff8b67a451b5f8
[  304.053124] RBP: ffff8b6795ca8900 R08: ffff8b6795ca8900 R09: 0000000000009ffb
[  304.053125] R10: 00000000ffffe000 R11: 3fffffffffffffff R12: ffff8b6795ca8900
[  304.053126] R13: ffff8b6790480000 R14: ffff8b67a4519ee0 R15: ffff8b67a451b5f8
[  304.053126] FS:  00007f56bb654800(0000) GS:ffff8b76db640000(0000) knlGS:0000000000000000
[  304.053127] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  304.053128] CR2: 0000560eb7cef688 CR3: 0000000126ed6001 CR4: 00000000007706e0
[  304.053129] PKRU: 55555554
[  304.053130] Call Trace:
[  304.053133]  ieee80211_assign_vif_chanctx+0x86/0x3f0 [mac80211]
[  304.053147]  __ieee80211_vif_release_channel+0x4f/0x130 [mac80211]
[  304.053157]  ieee80211_vif_release_channel+0x3a/0x50 [mac80211]
[  304.053167]  ieee80211_mgd_auth.cold+0x109/0x15d [mac80211]
[  304.053176]  cfg80211_mlme_auth+0x127/0x210 [cfg80211]
[  304.053188]  cfg80211_conn_do_work+0x197/0x3e0 [cfg80211]
[  304.053197]  cfg80211_connect+0x4ea/0x7b0 [cfg80211]
[  304.053206]  cfg80211_mgd_wext_connect+0xdc/0x190 [cfg80211]
[  304.053215]  ? _cond_resched+0x16/0x40
[  304.053217]  cfg80211_mgd_wext_siwessid+0x11c/0x160 [cfg80211]
[  304.053225]  ioctl_standard_iw_point+0x29b/0x360
[  304.053227]  ? __cfg80211_wext_giwessid+0x30/0x30 [cfg80211]
[  304.053235]  ? __rtnl_unlock+0x24/0x40
[  304.053237]  ioctl_standard_call+0xa1/0x100
[  304.053239]  wext_handle_ioctl+0x12f/0x170
[  304.053240]  sock_ioctl+0x209/0x320
[  304.053242]  __x64_sys_ioctl+0x83/0xb0
[  304.053245]  do_syscall_64+0x33/0x40
[  304.053246]  entry_SYSCALL_64_after_hwframe+0x44/0xa9
[  304.053248] RIP: 0033:0x7f56bb9e1b07
[  304.053250] Code: c0 75 b5 48 8d 3c 2b e8 17 ff ff ff 85 c0 78 b6 48 89 d8 5b 5d 41 5c c3 66 2e 0f 1f 84 00 00 00 00 00 90 b8 10 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 39 73 0c 00 f7 d8 64 89 01 48
[  304.053250] RSP: 002b:00007ffd73de3b18 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[  304.053252] RAX: ffffffffffffffda RBX: 000000000000000b RCX: 00007f56bb9e1b07
[  304.053252] RDX: 00007ffd73de3b20 RSI: 0000000000008b1a RDI: 0000000000000008
[  304.053253] RBP: 00000000013db560 R08: 0000000000000000 R09: 0000000000000007
[  304.053254] R10: 00007ffd73de39f0 R11: 0000000000000246 R12: 00000000013e68ac
[  304.053254] R13: 00007ffd73de3b20 R14: 0000000000000001 R15: 00000000013db578
[  304.053256] ---[ end trace d5a4e2ce4968bbf6 ]---
[  304.053258] ath11k_pci 0000:6d:00.0: failed to submit WMI_VDEV_STOP cmd
[  304.053259] ath11k_pci 0000:6d:00.0: failed to stop WMI vdev 0: -108
[  304.053259] ath11k_pci 0000:6d:00.0: failed to stop vdev 0: -108
[  309.057833] wlp109s0: authenticate with 3c:a6:2f:35:80:50
[  309.057847] ath11k_pci 0000:6d:00.0: failed to submit WMI_PEER_CREATE cmd
[  309.057849] ath11k_pci 0000:6d:00.0: failed to send peer create vdev_id 0 ret -108
[  309.057850] ath11k_pci 0000:6d:00.0: failed to create peer after vdev start delay: -108
[  309.057855] ath11k_pci 0000:6d:00.0: failed to submit WMI_PEER_CREATE cmd
[  309.057855] ath11k_pci 0000:6d:00.0: failed to send peer create vdev_id 0 ret -108
[  309.057856] ath11k_pci 0000:6d:00.0: failed to create peer after vdev start delay: -108
[  309.057858] ath11k_pci 0000:6d:00.0: failed to submit WMI_PEER_CREATE cmd
[  309.057858] ath11k_pci 0000:6d:00.0: failed to send peer create vdev_id 0 ret -108
[  309.057859] ath11k_pci 0000:6d:00.0: failed to create peer after vdev start delay: -108
[  309.057860] ath11k_pci 0000:6d:00.0: failed to submit WMI_PEER_CREATE cmd
[  314.162185] ath11k_warn: 15 callbacks suppressed
[  314.162187] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  314.162190] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  315.163202] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  315.163204] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  316.164247] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  316.164249] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  317.164650] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  317.164652] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  318.165588] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  318.165591] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  319.166500] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  319.166503] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  320.166632] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  320.166635] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  321.167696] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  321.167699] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  322.168741] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  322.168743] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  323.169159] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  323.169163] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  324.170112] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  324.170115] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  325.032930] ath11k_pci 0000:6d:00.0: failed to send WMI_START_SCAN_CMDID
[  325.032933] ath11k_pci 0000:6d:00.0: failed to start hw scan: -108
[  325.033118] ath11k_pci 0000:6d:00.0: fail to set monitor filter: -108
[  325.033170] ath11k_pci 0000:6d:00.0: failed to submit WMI_VDEV_DELETE_CMDID
[  325.033172] ath11k_pci 0000:6d:00.0: failed to delete WMI vdev 0: -108
[  325.033174] ath11k_pci 0000:6d:00.0: removing stale peer 3c:a6:2f:35:80:50 from vdev_id 0
[  325.033188] ath11k_pci 0000:6d:00.0: failed to clear rx_filter for monitor status ring: (-108)
[  325.045207] ath11k_pci 0000:6d:00.0: failed to send WMI_PDEV_SET_PARAM cmd
[  325.045210] ath11k_pci 0000:6d:00.0: failed to enable PMF QOS: (-108
```
**Metadata**
```
 [ins] ★ ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.13, NixOS, 21.05pre282669.e019872af81 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre282669.e019872af81, nixos-stable-20.09.3824.dec334fa196, nixos-unstable-21.05pre282432.311ceed827f, nixpkgs-unstable"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119546
