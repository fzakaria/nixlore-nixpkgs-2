From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rarely, my system can't run any new graphical application and gives me errors like "Cannot open display"
Date: Tue, 08 Mar 2022 18:31:06 +0000
Message-ID: <110494.c1062080359@nixpkgs.nixlore.dev>
In-Reply-To: <110494@nixpkgs.nixlore.dev>
References: <110494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110494#issuecomment-1062080359
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a while without this bug, I got it again today on `a4bf4434570.` (I was just doing some blender things). I think the issue is due to a segfault in QDBusConnection:
```
$ dmesg
[...]
[1840471.249875] QDBusConnection[473419]: segfault at 7ffb26330bf0 ip 00007ffb39b068fc sp 00007ffb26b5e9d0 error 4 in libQt5Core.so.5.15.2[7ffb398a6000+312000]
[1840471.249886] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[...]
```
there are many lines like that in my dmesg output, with some bluetooth and wifi related outputs around:
```
[1725051.416286] PM: suspend exit
[1725055.938286] wlo1: authenticate with 2c:79:d7:29:d1:20
[1725055.946024] wlo1: send auth to 2c:79:d7:29:d1:20 (try 1/3)
[1725055.984730] wlo1: authenticated
[1725055.986042] wlo1: associate with 2c:79:d7:29:d1:20 (try 1/3)
[1725055.999601] wlo1: RX AssocResp from 2c:79:d7:29:d1:20 (capab=0x411 status=0 aid=3)
[1725056.002605] wlo1: associated
[1725056.049478] IPv6: ADDRCONF(NETDEV_CHANGE): wlo1: link becomes ready
[1730470.210903] e1000e 0000:00:1f.6 eno2: NIC Link is Down
[1730470.452297] wlo1: deauthenticating from 2c:79:d7:29:d1:20 by local choice (Reason: 3=DEAUTH_LEAVING)
[1730472.124036] PM: suspend entry (s2idle)
[1730475.053661] Filesystems sync: 2.929 seconds
[1730477.082710] Bluetooth: hci0: Timed out waiting for suspend events
[1730477.082721] Bluetooth: hci0: Suspend timeout bit: 6
[1730477.082748] Bluetooth: hci0: Suspend notifier action (3) failed: -110
[1730477.082754] Freezing user space processes ... (elapsed 0.005 seconds) done.
[1730477.088265] OOM killer disabled.
[1730477.088267] Freezing remaining freezable tasks ... (elapsed 0.001 seconds) done.
[1730477.090039] printk: Suspending console(s) (use no_console_suspend to debug)
[1730477.095668] e1000e: EEE TX LPI TIMER: 00000011
[1730477.410520] ACPI: EC: interrupt blocked
[1731735.265777] ACPI: EC: interrupt unblocked
[1731735.518813] Bluetooth: hci0: urb 000000002cb341b1 submission failed (90)
[1731735.635619] ata1: SATA link down (SStatus 4 SControl 300)
[1731735.786176] OOM killer enabled.
[1731735.786177] Restarting tasks ... 
[1731735.786500] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops __SCT__tp_func_render_mmio [i915])
[1731735.791791] done.
[1731735.913326] PM: suspend exit
[1731736.723476] ata1: SATA link down (SStatus 4 SControl 300)
[1731740.776592] wlo1: authenticate with 2c:79:d7:29:d1:20
[1731740.783235] wlo1: send auth to 2c:79:d7:29:d1:20 (try 1/3)
[1731740.822935] wlo1: authenticated
[1731740.824573] wlo1: associate with 2c:79:d7:29:d1:20 (try 1/3)
[1731740.841402] wlo1: RX AssocResp from 2c:79:d7:29:d1:20 (capab=0x411 status=0 aid=3)
[1731740.844301] wlo1: associated
[1731740.879038] IPv6: ADDRCONF(NETDEV_CHANGE): wlo1: link becomes ready
[1743893.243036] ------------[ cut here ]------------
[1743893.243042] invalid packet lengths (hdrlen=24, len=16, crypt_len=0)
[1743893.243138] WARNING: CPU: 1 PID: 1554 at drivers/net/wireless/intel/iwlwifi/mvm/rxmq.c:208 iwl_mvm_rx_mpdu_mq+0x15a4/0x1670 [iwlmvm]
[1743893.243141] Modules linked in: serpent_avx2 serpent_avx_x86_64 serpent_sse2_x86_64 serpent_generic twofish_generic twofish_avx_x86_64 twofish_x86_64_3way twofish_x86_64 twofish_common xts exfat ses enclosure scsi_transport_sas snd_usb_audio snd_usbmidi_lib snd_rawmidi hid_jabra sd_mod uas usb_storage ccm rfcomm snd_seq_dummy snd_hrtimer snd_seq snd_seq_device xt_MASQUERADE nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo xt_addrtype br_netfilter dm_thin_pool dm_persistent_data dm_bio_prison dm_bufio snd_hda_codec_hdmi snd_hda_codec_realtek snd_hda_codec_generic af_packet cmac algif_hash algif_skcipher af_alg bnep uvcvideo btusb btrtl btbcm videobuf2_vmalloc btintel videobuf2_memops videobuf2_v4l2 bluetooth videobuf2_common videodev ecdh_generic mc ecc joydev hid_multitouch mousedev ip6table_nat iptable_nat nf_nat xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 libcrc32c ip6t_rpfilter ipt_rpfilter ip6table_raw iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG
[1743893.243251]  xt_tcpudp dell_rbtn snd_sof_pci snd_sof_intel_byt ip6table_filter snd_sof_intel_ipc sch_fq_codel ip6_tables snd_sof_intel_hda_common snd_soc_hdac_hda iptable_filter snd_sof_xtensa_dsp snd_sof_intel_hda snd_sof uinput msr ctr snd_soc_skl snd_soc_sst_ipc snd_soc_sst_dsp ee1004 snd_hda_ext_core snd_soc_acpi_intel_match snd_soc_acpi iTCO_wdt intel_pmc_bxt mei_wdt snd_soc_core nls_iso8859_1 dell_laptop nls_cp437 dell_wmi mei_hdcp i2c_designware_platform vfat intel_rapl_msr watchdog ledtrig_audio i2c_designware_core fat dell_smbios dcdbas snd_compress ac97_bus ext4 dell_smm_hwmon iwlmvm wmi_bmof dell_wmi_descriptor intel_wmi_thunderbolt x86_pkg_temp_thermal snd_pcm_dmaengine intel_powerclamp snd_hda_intel loop crc32c_generic cpufreq_powersave crc16 coretemp snd_intel_dspcfg i915 tun mbcache snd_hda_codec mac80211 crc32_pclmul tap ghash_clmulni_intel snd_hda_core jbd2 libarc4 e1000e rapl macvlan deflate veth intel_cstate intel_uncore bridge evdev iwlwifi mac_hid snd_hwdep stp llc ptp
[1743893.243372]  psmouse serio_raw efi_pstore vboxnetflt(O) snd_pcm pps_core cec processor_thermal_device snd_timer snd cfg80211 i2c_i801 mei_me soundcore drm_kms_helper intel_rapl_common intel_lpss_pci i2c_smbus vboxnetadp(O) intel_lpss mei intel_pch_thermal idma64 intel_gtt rfkill i2c_algo_bit virt_dma fb_sys_fops syscopyarea intel_soc_dts_iosf sysfillrect sysimgblt ucsi_acpi typec_ucsi thermal i2c_hid typec wmi vboxdrv(O) int3403_thermal tiny_power_button int340x_thermal_zone dell_smo8800 video pinctrl_cannonlake int3400_thermal acpi_thermal_rel battery button intel_hid intel_pmc_core acpi_pad ac sparse_keymap kvm_intel kvm drm agpgart irqbypass backlight fuse i2c_core pstore configfs efivarfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted tpm rng_core mmc_block hid_generic usbhid hid rtsx_pci_sdmmc xhci_pci ahci xhci_pci_renesas mmc_core libahci input_leds xhci_hcd led_class libata atkbd libps2 nvme crc32c_intel usbcore scsi_mod aesni_intel nvme_core libaes crypto_simd
[1743893.243517]  cryptd glue_helper t10_pi rtsx_pci crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common i8042 rtc_cmos serio dm_mod zfs(PO) zunicode(PO) zzstd(O) zlua(O) zavl(PO) icp(PO) zcommon(PO) znvpair(PO) spl(O)
[1743893.243560] CPU: 1 PID: 1554 Comm: irq/137-iwlwifi Tainted: P           O      5.10.75 #1-NixOS
[1743893.243563] Hardware name: Dell Inc. Latitude 5500/0M14W7, BIOS 1.10.1 12/18/2020
[1743893.243580] RIP: 0010:iwl_mvm_rx_mpdu_mq+0x15a4/0x1670 [iwlmvm]
[1743893.243586] Code: 00 00 00 00 00 e9 0f fd ff ff 44 89 f9 44 89 c2 44 89 ee 48 c7 c7 c0 a6 68 c1 44 89 04 24 c6 05 c5 00 04 00 01 e8 6f 48 d9 d6 <0f> 0b 44 8b 04 24 e9 6d f8 ff ff 41 c7 84 24 40 17 00 00 02 00 00
[1743893.243589] RSP: 0018:ffffb75185d3fd08 EFLAGS: 00010286
[1743893.243594] RAX: 0000000000000000 RBX: ffff98c3917a5000 RCX: ffff98c6ac458a88
[1743893.243597] RDX: 00000000ffffffd8 RSI: 0000000000000027 RDI: ffff98c6ac458a80
[1743893.243599] RBP: ffff98c3621af500 R08: ffffffff991381e8 R09: 0000000000009ffb
[1743893.243601] R10: 00000000ffffe000 R11: 3fffffffffffffff R12: ffff98c3834f1f08
[1743893.243604] R13: 0000000000000018 R14: ffffb75185d3fe28 R15: 0000000000000000
[1743893.243608] FS:  0000000000000000(0000) GS:ffff98c6ac440000(0000) knlGS:0000000000000000
[1743893.243611] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[1743893.243614] CR2: 0000125f31a8d0d0 CR3: 0000000015c10002 CR4: 00000000003706e0
[1743893.243616] DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
[1743893.243619] DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
[1743893.243621] Call Trace:
[1743893.243646]  iwl_pcie_rx_handle+0x3bb/0xa40 [iwlwifi]
[1743893.243658]  ? irq_thread_dtor+0xb0/0xb0
[1743893.243669]  iwl_pcie_irq_rx_msix_handler+0x4e/0xe0 [iwlwifi]
[1743893.243675]  irq_thread_fn+0x20/0x60
[1743893.243680]  irq_thread+0xe3/0x190
[1743893.243685]  ? irq_finalize_oneshot.part.0+0xf0/0xf0
[1743893.243689]  ? irq_thread_check_affinity+0xc0/0xc0
[1743893.243694]  kthread+0x11b/0x140
[1743893.243699]  ? __kthread_bind_mask+0x60/0x60
[1743893.243704]  ret_from_fork+0x1f/0x30
[1743893.243710] ---[ end trace 4b8e913b4fe57e9f ]---
[1744970.549909] mmc0: cannot verify signal voltage switch
[1744970.658181] mmc0: new ultra high speed SDR104 SDXC card at address aaaa
[1744970.658863] mmcblk0: mmc0:aaaa SR64G 59.5 GiB 
[1744970.666157]  mmcblk0: p1
[1748262.876564] QDBusConnection[46490]: segfault at 7f3cca417bf0 ip 00007f3cddbed8fc sp 00007f3ccac459d0 error 4 in libQt5Core.so.5.15.2[7f3cdd98d000+312000]
[1748262.876571] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1748402.565687] QDBusConnection[47870]: segfault at 7ff5f2141bf0 ip 00007ff6059178fc sp 00007ff5f296f9d0 error 4 in libQt5Core.so.5.15.2[7ff6056b7000+312000]
[1748402.565696] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1748448.472942] QDBusConnection[48376]: segfault at 7fde0a60dbf0 ip 00007fde1dde38fc sp 00007fde0ae3b9d0 error 4 in libQt5Core.so.5.15.2[7fde1db83000+312000]
[1748448.472951] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1748502.920179] QDBusConnection[48918]: segfault at 7fbf4f560bf0 ip 00007fbf66d508fc sp 00007fbf4fd639d0 error 4 in libQt5Core.so.5.15.2[7fbf66af0000+312000]
[1748502.920188] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1748820.391725] QDBusConnection[51586]: segfault at 7f2a55447bf0 ip 00007f2a68c1d8fc sp 00007f2a55c759d0 error 4 in libQt5Core.so.5.15.2[7f2a689bd000+312000]
[1748820.391732] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1749822.794152] QDBusConnection[60832]: segfault at 7f31aa1babf0 ip 00007f31bd9908fc sp 00007f31aa9e89d0 error 4 in libQt5Core.so.5.15.2[7f31bd730000+312000]
[1749822.794159] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1758121.632513] QDBusConnection[134072]: segfault at 7ff86cf0ebf0 ip 00007ff8806e48fc sp 00007ff86d73c9d0 error 4 in libQt5Core.so.5.15.2[7ff880484000+312000]
[1758121.632524] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1760526.073597] QDBusConnection[158341]: segfault at 7ff3f62fabf0 ip 00007ff409ad08fc sp 00007ff3f6b289d0 error 4 in libQt5Core.so.5.15.2[7ff409870000+312000]
[1760526.073604] Code: 6c 24 60 48 03 6d 10 0f b6 45 00 83 e0 03 83 e8 01 83 f8 01 0f 87 9d 06 00 00 48 8d 45 01 48 89 44 24 10 48 8b 3c 24 48 8b 07 <ff> 10 48 8b 2d 53 ba 19 00 48 8b 74 24 08 48 89 44 24 70 48 8d 94
[1770115.870957] e1000e 0000:00:1f.6 eno2: NIC Link is Down
[1770116.128103] wlo1: deauthenticating from 2c:79:d7:29:d1:20 by local choice (Reason: 3=DEAUTH_LEAVING)
[1770118.741723] PM: suspend entry (s2idle)
[1770118.837272] Filesystems sync: 0.095 seconds
[1770120.861579] Bluetooth: hci0: Timed out waiting for suspend events
[1770120.861584] Bluetooth: hci0: Suspend timeout bit: 6
[1770120.861598] Bluetooth: hci0: Suspend notifier action (3) failed: -110
[1770120.861601] Freezing user space processes ... (elapsed 0.003 seconds) done.
[1770120.864948] OOM killer disabled.
[1770120.864949] Freezing remaining freezable tasks ... (elapsed 0.001 seconds) done.
[1770120.866405] printk: Suspending console(s) (use no_console_suspend to debug)
[1770120.943134] e1000e: EEE TX LPI TIMER: 00000011
[1770121.248792] ACPI: EC: interrupt blocked
[1801578.153488] ACPI: EC: interrupt unblocked
[1801578.406431] Bluetooth: hci0: urb 000000003fecff0f submission failed (90)
[1801578.523387] ata1: SATA link down (SStatus 4 SControl 300)
[1801578.658713] OOM killer enabled.
[1801578.658714] Restarting tasks ... 
[1801578.659081] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops __SCT__tp_func_render_mmio [i915])
[1801578.669436] done.
[1801578.916264] PM: suspend exit
[1801578.920423] mmc0: cannot verify signal voltage switch
[1801579.858644] ata1: SATA link down (SStatus 4 SControl 300)
[1801583.935166] wlo1: authenticate with 04:f0:21:2e:42:ed
[1801583.938588] wlo1: send auth to 04:f0:21:2e:42:ed (try 1/3)
[1801584.078131] wlo1: authenticated
[1801584.079238] wlo1: associate with 04:f0:21:2e:42:ed (try 1/3)
[1801584.081574] wlo1: RX AssocResp from 04:f0:21:2e:42:ed (capab=0x1 status=0 aid=7)
[1801584.084285] wlo1: associated
[1801584.089435] IPv6: ADDRCONF(NETDEV_CHANGE): wlo1: link becomes ready
[1802944.765392] ata1: SATA link down (SStatus 4 SControl 300)
[1804062.210079] ata1: SATA link down (SStatus 4 SControl 300)
[1805728.683683] ata1: SATA link down (SStatus 4 SControl 300)
[1805960.401807] ata1: SATA link down (SStatus 4 SControl 300)
[1806602.498988] ata1: SATA link down (SStatus 4 SControl 300)
[1808387.509698] ata1: SATA link down (SStatus 4 SControl 300)
[1808812.433053] ata1: SATA link down (SStatus 4 SControl 300)
[1809383.028422] ata1: SATA link down (SStatus 4 SControl 300)
[1809885.125121] ata1: SATA link down (SStatus 4 SControl 300)
[1810655.645361] ata1: SATA link down (SStatus 4 SControl 300)
[1811389.158705] e1000e 0000:00:1f.6 eno2: NIC Link is Down
[1811389.345126] wlo1: deauthenticating from 04:f0:21:2e:42:ed by local choice (Reason: 3=DEAUTH_LEAVING)
[1811392.525460] PM: suspend entry (s2idle)
[1811394.634764] Filesystems sync: 2.109 seconds
[1811396.653892] Bluetooth: hci0: Timed out waiting for suspend events
[1811396.653901] Bluetooth: hci0: Suspend timeout bit: 6
[1811396.653925] Bluetooth: hci0: Suspend notifier action (3) failed: -110
[1811396.653930] Freezing user space processes ... (elapsed 0.005 seconds) done.
[1811396.659253] OOM killer disabled.
[1811396.659255] Freezing remaining freezable tasks ... (elapsed 0.002 seconds) done.
[1811396.661485] printk: Suspending console(s) (use no_console_suspend to debug)
[1811396.740520] e1000e: EEE TX LPI TIMER: 00000011
[1811397.060942] ACPI: EC: interrupt blocked
[1813361.806667] ACPI: EC: interrupt unblocked
[1813362.035800] Bluetooth: hci0: urb 00000000ef40b970 submission failed (90)
[1813362.152540] ata1: SATA link down (SStatus 4 SControl 300)
[1813362.307760] OOM killer enabled.
[1813362.307762] Restarting tasks ... 
[1813362.323921] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:02.0 (ops __SCT__tp_func_render_mmio [i915])
[1813362.327144] done.
[1813362.561820] PM: suspend exit
[1813362.592684] mmc0: cannot verify signal voltage switch
[1813367.754287] wlo1: authenticate with 2c:d0:2d:7d:84:9e
[1813367.755506] wlo1: send auth to 2c:d0:2d:7d:84:9e (try 1/3)
[1813367.866704] wlo1: authenticated
[1813367.867455] wlo1: associate with 2c:d0:2d:7d:84:9e (try 1/3)
[1813367.929514] wlo1: RX AssocResp from 2c:d0:2d:7d:84:9e (capab=0x111 status=0 aid=4)
[1813367.931525] wlo1: associated
[1813367.967633] wlo1: Limiting TX power to 11 dBm as advertised by 2c:d0:2d:7d:84:9e
[1813368.199185] IPv6: ADDRCONF(NETDEV_CHANGE): wlo1: link becomes ready
[1813989.942579] e1000e 0000:00:1f.6 eno2: NIC Link is Down
[1813990.136993] wlo1: deauthenticating from 2c:d0:2d:7d:84:9e by local choice (Reason: 3=DEAUTH_LEAVING)
[1813992.195288] PM: suspend entry (s2idle)
[1813996.256796] Filesystems sync: 4.061 seconds
[1813998.289266] Bluetooth: hci0: Timed out waiting for suspend events
[1813998.289275] Bluetooth: hci0: Suspend timeout bit: 6
[1813998.289299] Bluetooth: hci0: Suspend notifier action (3) failed: -110
```
In journalctl, I have this (not sure the SSDP error is linked, I often get such errors these days, no idea why):
```
mars 08 19:28:07 bestos xsession[1540663]: SSDP error: {
mars 08 19:28:07 bestos xsession[1540663]:   type: 'ssdp',
mars 08 19:28:07 bestos xsession[1540663]:   error: {
mars 08 19:28:07 bestos xsession[1540663]:     type: 'send',
mars 08 19:28:07 bestos xsession[1540663]:     error: Error: send ENETUNREACH 239.255.255.250:1900
mars 08 19:28:07 bestos xsession[1540663]:         at doSend (node:dgram:713:16)
mars 08 19:28:07 bestos xsession[1540663]:         at defaultTriggerAsyncIdScope (node:internal/async_hooks:431:12)
mars 08 19:28:07 bestos xsession[1540663]:         at afterDns (node:dgram:659:5)
mars 08 19:28:07 bestos xsession[1540663]:         at processTicksAndRejections (node:internal/process/task_queues:82:21) {
mars 08 19:28:07 bestos xsession[1540663]:       errno: -101,
mars 08 19:26:47 bestos systemd[1]: systemd-coredump@177-551228-0.service: Deactivated successfully.
mars 08 19:26:48 bestos cupsd[2364]: Expiring subscriptions...
mars 08 19:26:49 bestos xsession[1540663]:   error:
mars 08 19:26:49 bestos xsession[551311]: No protocol specified
mars 08 19:26:49 bestos xsession[551311]: qt.qpa.xcb: could not connect to display :0
mars 08 19:26:49 bestos xsession[551311]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
mars 08 19:26:49 bestos xsession[551311]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
mars 08 19:26:49 bestos xsession[551311]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
mars 08 19:26:49 bestos systemd[1]: Started Process Core Dump (PID 551312/UID 0).
mars 08 19:26:49 bestos systemd-coredump[551313]: [🡕] Process 551311 (thumbnail.so) of user 1000 dumped core.
mars 08 19:26:49 bestos systemd[1]: systemd-coredump@178-551312-0.service: Deactivated successfully.
mars 08 19:26:51 bestos xsession[551410]: No protocol specified
mars 08 19:26:51 bestos xsession[551410]: qt.qpa.xcb: could not connect to display :0
mars 08 19:26:51 bestos xsession[551410]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
mars 08 19:26:51 bestos xsession[551410]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
mars 08 19:26:51 bestos xsession[551410]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
mars 08 19:26:51 bestos systemd[1]: Started Process Core Dump (PID 551411/UID 0).
mars 08 19:26:51 bestos systemd-coredump[551412]: [🡕] Process 551410 (thumbnail.so) of user 1000 dumped core.
mars 08 19:26:51 bestos systemd[1]: systemd-coredump@179-551411-0.service: Deactivated successfully.
mars 08 19:26:53 bestos xsession[551486]: No protocol specified
mars 08 19:26:53 bestos xsession[551486]: qt.qpa.xcb: could not connect to display :0
mars 08 19:26:53 bestos xsession[551486]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
mars 08 19:26:53 bestos xsession[551486]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
mars 08 19:26:53 bestos xsession[551486]: Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
mars 08 19:26:53 bestos systemd[1]: Started Process Core Dump (PID 551487/UID 0).
```
