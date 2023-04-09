From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Sun, 09 Apr 2023 13:32:15 +0000
Message-ID: <223690.c1501129958@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1501129958
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue, which might be related:
My laptop with Ryzen 6800H & RX 6850M XT fails to suspend.
After I run `systemctl suspend` or `sudo systemctl suspend`, my laptop screen goes blank after 0.5 seconds, then it wakes up automatically after 5 seconds & then it goes blank again after 5 seconds. But it still doesn't enter suspend (the power button & other LEDs remain solid instead of blinking).
Curiously, `sudo pm-suspend` works without any issues. Even more curiously, `PM_DEBUG=true sudo pm-suspend` has the same behavior as `systemctl suspend`.

Here is the dmesg output for `systemctl suspend`
```
[ 3531.806232] PM: suspend entry (deep)
[ 3531.822353] Filesystems sync: 0.016 seconds
[ 3532.087298] Freezing user space processes
[ 3532.088759] Freezing user space processes completed (elapsed 0.001 seconds)
[ 3532.088762] OOM killer disabled.
[ 3532.088763] Freezing remaining freezable tasks
[ 3532.089739] Freezing remaining freezable tasks completed (elapsed 0.000 seconds)
[ 3532.089755] printk: Suspending console(s) (use no_console_suspend to debug)
[ 3532.108526] queueing ieee80211 work while going to suspend
[ 3532.109646] amdgpu 0000:03:00.0: amdgpu: Failed to disallow df cstate
[ 3532.109668] ------------[ cut here ]------------
[ 3532.109669] WARNING: CPU: 14 PID: 33555 at drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/amdgpu_dm.c:2489 dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 3532.110186] Modules linked in: ccm af_packet uinput cmac algif_hash algif_skcipher af_alg bnep amdgpu msr mt7921e mt7921_common mt76_connac_lib snd_hda_codec_realtek mt76 snd_hda_codec_generic mousedev mac80211 ledtrig_audio snd_hda_codec_hdmi iommu_v2 gpu_sched snd_hda_intel drm_buddy drm_ttm_helper snd_intel_dspcfg ttm btusb snd_intel_sdw_acpi edac_mce_amd btrtl snd_hda_codec drm_display_helper edac_core intel_rapl_msr btbcm intel_rapl_common btintel crc32_pclmul btmtk polyval_clmulni hid_multitouch drm_kms_helper r8169 snd_hda_core polyval_generic gf128mul nls_iso8859_1 ghash_clmulni_intel wmi_bmof bluetooth cfg80211 agpgart sha512_ssse3 ideapad_laptop realtek snd_hwdep sha512_generic sparse_keymap nls_cp437 snd_pcm aesni_intel i2c_algo_bit ucsi_acpi wdat_wdt syscopyarea platform_profile typec_ucsi sp5100_tco vfat ecdh_generic crypto_simd mdio_devres fat snd_timer rfkill cryptd snd ecc typec rapl sysfillrect watchdog tpm_crb video k10temp i2c_piix4 libphy libaes cdc_acm sysimgblt
[ 3532.110260]  soundcore libarc4 thermal roles battery wmi i2c_hid_acpi ip6_tables tpm_tis i2c_hid tpm_tis_core joydev xt_conntrack tiny_power_button nf_conntrack i2c_designware_platform acpi_cpufreq evdev i2c_designware_core acpi_tad nf_defrag_ipv6 input_leds button ac led_class nf_defrag_ipv4 mac_hid serio_raw ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat nf_tables sch_fq_codel libcrc32c nfnetlink ctr loop cpufreq_ondemand tun tap macvlan bridge stp llc kvm_amd ccp kvm drm irqbypass fuse backlight deflate i2c_core efi_pstore configfs efivarfs tpm rng_core dmi_sysfs ip_tables x_tables autofs4 hid_generic ext4 usbhid hid crc32c_generic crc16 mbcache jbd2 xhci_pci xhci_pci_renesas xhci_hcd nvme thunderbolt nvme_core atkbd usbcore libps2 vivaldi_fmap t10_pi crc32c_intel crc64_rocksoft crc64 crc_t10dif i8042 usb_common crct10dif_generic crct10dif_pclmul crct10dif_common rtc_cmos serio dm_mod dax
[ 3532.110334] CPU: 14 PID: 33555 Comm: kworker/u32:16 Tainted: G        W          6.2.10 #1-NixOS
[ 3532.110338] Hardware name: LENOVO 82UH/LNVNB161216, BIOS K9CN34WW 07/22/2022
[ 3532.110341] Workqueue: events_unbound async_run_entry_fn
[ 3532.110349] RIP: 0010:dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 3532.110561] Code: 4c 89 e7 e8 fc eb 1f 00 48 89 ef e8 34 db 00 00 4c 89 f7 e8 0c bb ff ff e9 f0 fe ff ff 4c 89 e6 4c 89 ef e8 ac 15 20 00 eb d6 <0f> 0b e9 9b fe ff ff e8 9e 25 23 e6 66 66 2e 0f 1f 84 00 00 00 00
[ 3532.110563] RSP: 0018:ffffa8c94a847d10 EFLAGS: 00010286
[ 3532.110565] RAX: 0000000000000000 RBX: ffff8b198d218980 RCX: 0000000000000000
[ 3532.110566] RDX: 0000000000000000 RSI: ffffffffa816606a RDI: ffff8b198d200000
[ 3532.110567] RBP: ffff8b198d200000 R08: ffffffffa8857120 R09: 00000000a91f06f6
[ 3532.110567] R10: ffffffffffffffff R11: ffffffffa890d0d8 R12: ffff8b198d200000
[ 3532.110568] R13: 0000000000000001 R14: ffff8b198d2169f8 R15: ffff8b198e5b7808
[ 3532.110569] FS:  0000000000000000(0000) GS:ffff8b1cae980000(0000) knlGS:0000000000000000
[ 3532.110570] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 3532.110571] CR2: 00007f666628d81c CR3: 000000019a410000 CR4: 0000000000750ee0
[ 3532.110572] PKRU: 55555554
[ 3532.110572] Call Trace:
[ 3532.110575]  <TASK>
[ 3532.110580]  amdgpu_device_ip_suspend_phase1+0x71/0xe0 [amdgpu]
[ 3532.110710]  amdgpu_device_suspend+0xc7/0x180 [amdgpu]
[ 3532.110838]  pci_pm_suspend+0x77/0x160
[ 3532.110842]  ? __pfx_pci_pm_suspend+0x10/0x10
[ 3532.110844]  dpm_run_callback+0x8c/0x1e0
[ 3532.110847]  __device_suspend+0xf1/0x4f0
[ 3532.110849]  async_suspend+0x1e/0x70
[ 3532.110851]  async_run_entry_fn+0x34/0x130
[ 3532.110853]  process_one_work+0x1c8/0x3c0
[ 3532.110857]  worker_thread+0x51/0x390
[ 3532.110859]  ? __pfx_worker_thread+0x10/0x10
[ 3532.110861]  kthread+0xed/0x120
[ 3532.110863]  ? __pfx_kthread+0x10/0x10
[ 3532.110865]  ret_from_fork+0x2c/0x50
[ 3532.110869]  </TASK>
[ 3532.110870] ---[ end trace 0000000000000000 ]---
[ 3532.405191] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[ 3532.405338] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
[ 3538.036639] amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000000 SMN_C2PMSG_82:0x00000000
[ 3538.036642] amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
[ 3538.036645] amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
[ 3538.036646] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -62
[ 3540.036736] [drm] psp gfx command UNKNOWN CMD(0xFFFFFFFF) failed and response status is (0xFFFFFFFF)
[ 3540.036740] [drm:psp_suspend [amdgpu]] *ERROR* Failed to terminate tmr
[ 3540.036903] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <psp> failed -22
[ 3540.039748] ACPI: EC: interrupt blocked
[ 3540.068622] amdgpu 0000:03:00.0: amdgpu: MODE1 reset
[ 3540.068631] amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset
[ 3540.165412] nvme 0000:06:00.0: VC buffer not found in pci_save_vc_state
[ 3540.166554] amdgpu 0000:03:00.0: amdgpu: GPU psp mode1 reset
[ 3540.421912] [drm] psp is not working correctly before mode1 reset!
[ 3540.421913] amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset failed
[ 3540.421963] amdgpu 0000:03:00.0: PM: pci_pm_suspend_noirq(): amdgpu_pmops_suspend_noirq+0x0/0x40 [amdgpu] returns -22
[ 3540.422095] amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_suspend_noirq+0x0/0x2a0 returns -22
[ 3540.422100] amdgpu 0000:03:00.0: PM: failed to suspend async: error -22
[ 3540.422630] ACPI: EC: interrupt unblocked
[ 3540.647408] PM: noirq suspend of devices failed
[ 3540.649004] [drm] PCIE GART of 512M enabled (table at 0x00000082FEB00000).
[ 3540.649029] [drm] PSP is resuming...
[ 3540.649207] [drm] PCIE GART of 1024M enabled (table at 0x000000F41FC00000).
[ 3540.649238] [drm] PSP is resuming...
[ 3540.666039] nvme nvme0: Shutdown timeout set to 10 seconds
[ 3540.669318] nvme nvme0: 16/0/0 default/read/poll queues
[ 3540.671128] [drm] reserve 0xa00000 from 0xf41e000000 for PSP TMR
[ 3541.441333] amdgpu 0000:36:00.0: amdgpu: RAS: optional ras ta ucode is not available
[ 3541.451720] amdgpu 0000:36:00.0: amdgpu: RAP: optional rap ta ucode is not available
[ 3541.451722] amdgpu 0000:36:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[ 3541.451724] amdgpu 0000:36:00.0: amdgpu: SMU is resuming...
[ 3541.452093] amdgpu 0000:36:00.0: amdgpu: SMU is resumed successfully!
[ 3541.453532] [drm] DMUB hardware initialized: version=0x0400002E
[ 3541.659457] [drm] kiq ring mec 2 pipe 1 q 0
[ 3541.663593] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[ 3541.664169] [drm] JPEG decode initialized successfully.
[ 3541.664181] amdgpu 0000:36:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[ 3541.664183] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[ 3541.664185] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[ 3541.664185] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
[ 3541.664186] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
[ 3541.664187] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
[ 3541.664188] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
[ 3541.664188] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
[ 3541.664189] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
[ 3541.664190] amdgpu 0000:36:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
[ 3541.664191] amdgpu 0000:36:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
[ 3541.664192] amdgpu 0000:36:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 1
[ 3541.664193] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 1
[ 3541.664193] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 1
[ 3541.664194] amdgpu 0000:36:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 1
[ 3549.278279] [drm:psp_v11_0_memory_training [amdgpu]] *ERROR* send training msg failed.
[ 3549.278474] [drm:psp_resume [amdgpu]] *ERROR* Failed to process memory training!
[ 3549.278630] [drm:amdgpu_device_fw_loading [amdgpu]] *ERROR* resume of IP block <psp> failed -62
[ 3549.278765] amdgpu 0000:03:00.0: amdgpu: amdgpu_device_ip_resume failed (-62).
[ 3549.278766] amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
[ 3549.278772] amdgpu 0000:03:00.0: PM: failed to resume async: error -62
[ 3549.281863] OOM killer enabled.
[ 3549.281865] Restarting tasks ... done.
[ 3549.287585] random: crng reseeded on system resumption
[ 3549.600078] PM: suspend exit
[ 3549.600179] PM: suspend entry (s2idle)
[ 3549.617504] Filesystems sync: 0.017 seconds
[ 3549.619985] Freezing user space processes
[ 3549.621478] Freezing user space processes completed (elapsed 0.001 seconds)
[ 3549.621480] OOM killer disabled.
[ 3549.621481] Freezing remaining freezable tasks
[ 3549.622600] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[ 3549.622606] printk: Suspending console(s) (use no_console_suspend to debug)
[ 3549.641515] queueing ieee80211 work while going to suspend
[ 3549.642135] amdgpu 0000:03:00.0: amdgpu: Failed to disallow df cstate
[ 3549.642146] ------------[ cut here ]------------
[ 3549.642147] WARNING: CPU: 6 PID: 33609 at drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/amdgpu_dm.c:2489 dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 3549.642384] Modules linked in: ccm af_packet uinput cmac algif_hash algif_skcipher af_alg bnep amdgpu msr mt7921e mt7921_common mt76_connac_lib snd_hda_codec_realtek mt76 snd_hda_codec_generic mousedev mac80211 ledtrig_audio snd_hda_codec_hdmi iommu_v2 gpu_sched snd_hda_intel drm_buddy drm_ttm_helper snd_intel_dspcfg ttm btusb snd_intel_sdw_acpi edac_mce_amd btrtl snd_hda_codec drm_display_helper edac_core intel_rapl_msr btbcm intel_rapl_common btintel crc32_pclmul btmtk polyval_clmulni hid_multitouch drm_kms_helper r8169 snd_hda_core polyval_generic gf128mul nls_iso8859_1 ghash_clmulni_intel wmi_bmof bluetooth cfg80211 agpgart sha512_ssse3 ideapad_laptop realtek snd_hwdep sha512_generic sparse_keymap nls_cp437 snd_pcm aesni_intel i2c_algo_bit ucsi_acpi wdat_wdt syscopyarea platform_profile typec_ucsi sp5100_tco vfat ecdh_generic crypto_simd mdio_devres fat snd_timer rfkill cryptd snd ecc typec rapl sysfillrect watchdog tpm_crb video k10temp i2c_piix4 libphy libaes cdc_acm sysimgblt
[ 3549.642426]  soundcore libarc4 thermal roles battery wmi i2c_hid_acpi ip6_tables tpm_tis i2c_hid tpm_tis_core joydev xt_conntrack tiny_power_button nf_conntrack i2c_designware_platform acpi_cpufreq evdev i2c_designware_core acpi_tad nf_defrag_ipv6 input_leds button ac led_class nf_defrag_ipv4 mac_hid serio_raw ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat nf_tables sch_fq_codel libcrc32c nfnetlink ctr loop cpufreq_ondemand tun tap macvlan bridge stp llc kvm_amd ccp kvm drm irqbypass fuse backlight deflate i2c_core efi_pstore configfs efivarfs tpm rng_core dmi_sysfs ip_tables x_tables autofs4 hid_generic ext4 usbhid hid crc32c_generic crc16 mbcache jbd2 xhci_pci xhci_pci_renesas xhci_hcd nvme thunderbolt nvme_core atkbd usbcore libps2 vivaldi_fmap t10_pi crc32c_intel crc64_rocksoft crc64 crc_t10dif i8042 usb_common crct10dif_generic crct10dif_pclmul crct10dif_common rtc_cmos serio dm_mod dax
[ 3549.642476] CPU: 6 PID: 33609 Comm: kworker/u32:70 Tainted: G        W          6.2.10 #1-NixOS
[ 3549.642478] Hardware name: LENOVO 82UH/LNVNB161216, BIOS K9CN34WW 07/22/2022
[ 3549.642480] Workqueue: events_unbound async_run_entry_fn
[ 3549.642484] RIP: 0010:dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 3549.642677] Code: 4c 89 e7 e8 fc eb 1f 00 48 89 ef e8 34 db 00 00 4c 89 f7 e8 0c bb ff ff e9 f0 fe ff ff 4c 89 e6 4c 89 ef e8 ac 15 20 00 eb d6 <0f> 0b e9 9b fe ff ff e8 9e 25 23 e6 66 66 2e 0f 1f 84 00 00 00 00
[ 3549.642679] RSP: 0018:ffffa8c9433f7d10 EFLAGS: 00010282
[ 3549.642680] RAX: 0000000000000000 RBX: ffff8b198d218980 RCX: 0000000000000000
[ 3549.642681] RDX: 0000000000000000 RSI: ffffffffa816606a RDI: ffff8b198d200000
[ 3549.642682] RBP: ffff8b198d200000 R08: ffffffffa8857120 R09: 00000000a91f2b96
[ 3549.642683] R10: ffffffffffffffff R11: ffffffffa890dbe8 R12: ffff8b198d200000
[ 3549.642684] R13: 0000000000000001 R14: ffff8b198d2169f8 R15: ffff8b198e5b70e8
[ 3549.642685] FS:  0000000000000000(0000) GS:ffff8b1cae780000(0000) knlGS:0000000000000000
[ 3549.642686] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 3549.642686] CR2: 00007f666627edd4 CR3: 00000001e086c000 CR4: 0000000000750ee0
[ 3549.642687] PKRU: 55555554
[ 3549.642688] Call Trace:
[ 3549.642691]  <TASK>
[ 3549.642695]  amdgpu_device_ip_suspend_phase1+0x71/0xe0 [amdgpu]
[ 3549.642828]  amdgpu_device_suspend+0xc7/0x180 [amdgpu]
[ 3549.642951]  pci_pm_suspend+0x77/0x160
[ 3549.642954]  ? __pfx_pci_pm_suspend+0x10/0x10
[ 3549.642956]  dpm_run_callback+0x8c/0x1e0
[ 3549.642959]  __device_suspend+0xf1/0x4f0
[ 3549.642962]  async_suspend+0x1e/0x70
[ 3549.642964]  async_run_entry_fn+0x34/0x130
[ 3549.642966]  process_one_work+0x1c8/0x3c0
[ 3549.642970]  worker_thread+0x51/0x390
[ 3549.642972]  ? __pfx_worker_thread+0x10/0x10
[ 3549.642974]  kthread+0xed/0x120
[ 3549.642976]  ? __pfx_kthread+0x10/0x10
[ 3549.642977]  ret_from_fork+0x2c/0x50
[ 3549.642981]  </TASK>
[ 3549.642982] ---[ end trace 0000000000000000 ]---
[ 3549.939679] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[ 3549.939825] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
[ 3555.600745] amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000000 SMN_C2PMSG_82:0x00000000
[ 3555.600747] amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
[ 3555.600750] amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
[ 3555.600751] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -62
[ 3557.600740] [drm] psp gfx command UNKNOWN CMD(0xFFFFFFFF) failed and response status is (0xFFFFFFFF)
[ 3557.600743] [drm:psp_suspend [amdgpu]] *ERROR* Failed to terminate tmr
[ 3557.601080] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <psp> failed -22
[ 3557.604179] ACPI: EC: interrupt blocked
[ 3575.436015] ACPI: EC: interrupt unblocked
[ 3576.337058] [drm] PCIE GART of 1024M enabled (table at 0x000000F41FC00000).
[ 3576.337082] [drm] PSP is resuming...
[ 3576.343656] [drm] PCIE GART of 512M enabled (table at 0x00000082FEB00000).
[ 3576.343677] [drm] PSP is resuming...
[ 3576.359216] [drm] reserve 0xa00000 from 0xf41e000000 for PSP TMR
[ 3577.132397] amdgpu 0000:36:00.0: amdgpu: RAS: optional ras ta ucode is not available
[ 3577.142704] amdgpu 0000:36:00.0: amdgpu: RAP: optional rap ta ucode is not available
[ 3577.142706] amdgpu 0000:36:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[ 3577.142708] amdgpu 0000:36:00.0: amdgpu: SMU is resuming...
[ 3577.143699] amdgpu 0000:36:00.0: amdgpu: SMU is resumed successfully!
[ 3577.145070] [drm] DMUB hardware initialized: version=0x0400002E
[ 3577.352164] [drm] kiq ring mec 2 pipe 1 q 0
[ 3577.356467] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[ 3577.357056] [drm] JPEG decode initialized successfully.
[ 3577.357064] amdgpu 0000:36:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[ 3577.357066] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[ 3577.357067] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[ 3577.357068] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
[ 3577.357068] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
[ 3577.357069] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
[ 3577.357070] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
[ 3577.357070] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
[ 3577.357071] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
[ 3577.357072] amdgpu 0000:36:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
[ 3577.357073] amdgpu 0000:36:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
[ 3577.357073] amdgpu 0000:36:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 1
[ 3577.357074] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 1
[ 3577.357075] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 1
[ 3577.357076] amdgpu 0000:36:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 1
[ 3579.943317] [drm:psp_hw_start [amdgpu]] *ERROR* PSP load kdb failed!
[ 3579.943490] [drm:psp_resume [amdgpu]] *ERROR* PSP resume failed
[ 3579.943640] [drm:amdgpu_device_fw_loading [amdgpu]] *ERROR* resume of IP block <psp> failed -62
[ 3579.943783] amdgpu 0000:03:00.0: amdgpu: amdgpu_device_ip_resume failed (-62).
[ 3579.943784] amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
[ 3579.943795] amdgpu 0000:03:00.0: PM: failed to resume async: error -62
[ 3579.947575] OOM killer enabled.
[ 3579.947579] Restarting tasks ... done.
[ 3579.950001] random: crng reseeded on system resumption
[ 3580.262595] PM: suspend exit
```
Here is the dmesg output for `sudo pm-suspend`
```
4858.351615]  </TASK>
[ 4858.351615] ---[ end trace 0000000000000000 ]---
[ 4858.581783] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[ 4858.581956] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
[ 4858.803973] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* failed to halt cp gfx
[ 4858.804214] amdgpu 0000:03:00.0: amdgpu: SMU: response:0xFFFFFFFF for index:7 param:0x00000000 message:DisableAllSmuFeatures?
[ 4858.804217] amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
[ 4858.804220] amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
[ 4858.804220] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -121
[ 4858.804366] amdgpu 0000:03:00.0: amdgpu: SMU: response:0xFFFFFFFF for index:46 param:0x00000000 message:PrepareMp1ForUnload?
[ 4858.804367] amdgpu 0000:03:00.0: amdgpu: [PrepareMp1] Failed!
[ 4858.804368] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* SMC failed to set mp1 state 2, -121
[ 4866.069225] [drm] PSP is resuming...
[ 4866.300264] [drm:psp_hw_start [amdgpu]] *ERROR* PSP create ring failed!
[ 4866.300404] [drm:psp_resume [amdgpu]] *ERROR* PSP resume failed
[ 4866.300503] [drm:amdgpu_device_fw_loading [amdgpu]] *ERROR* resume of IP block <psp> failed -62
[ 4866.300592] amdgpu 0000:03:00.0: amdgpu: amdgpu_device_ip_resume failed (-62).
[ 4909.124991] PM: suspend entry (deep)
[ 4909.126770] Filesystems sync: 0.001 seconds
[ 4909.393629] Freezing user space processes
[ 4909.427025] Freezing user space processes completed (elapsed 0.033 seconds)
[ 4909.427038] OOM killer disabled.
[ 4909.427040] Freezing remaining freezable tasks
[ 4909.428163] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[ 4909.428241] printk: Suspending console(s) (use no_console_suspend to debug)
[ 4909.428713] wlp4s0: deauthenticating from 30:cc:21:e3:6c:62 by local choice (Reason: 3=DEAUTH_LEAVING)
[ 4909.657909] r8169 0000:05:00.0 enp5s0: Link is Down
[ 4910.038318] amdgpu 0000:03:00.0: amdgpu: Failed to disallow df cstate
[ 4910.038329] ------------[ cut here ]------------
[ 4910.038330] WARNING: CPU: 12 PID: 49361 at drivers/gpu/drm/amd/amdgpu/../display/amdgpu_dm/amdgpu_dm.c:2489 dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 4910.038554] Modules linked in: snd_seq_dummy snd_seq snd_seq_device ccm af_packet uinput cmac algif_hash algif_skcipher af_alg bnep amdgpu msr mt7921e mt7921_common mt76_connac_lib snd_hda_codec_realtek mt76 snd_hda_codec_generic mousedev mac80211 ledtrig_audio snd_hda_codec_hdmi iommu_v2 gpu_sched snd_hda_intel drm_buddy drm_ttm_helper snd_intel_dspcfg ttm btusb snd_intel_sdw_acpi edac_mce_amd btrtl snd_hda_codec drm_display_helper edac_core intel_rapl_msr btbcm intel_rapl_common btintel crc32_pclmul btmtk polyval_clmulni hid_multitouch drm_kms_helper r8169 snd_hda_core polyval_generic gf128mul nls_iso8859_1 ghash_clmulni_intel wmi_bmof bluetooth cfg80211 agpgart sha512_ssse3 ideapad_laptop realtek snd_hwdep sha512_generic sparse_keymap nls_cp437 snd_pcm aesni_intel i2c_algo_bit ucsi_acpi wdat_wdt syscopyarea platform_profile typec_ucsi sp5100_tco vfat ecdh_generic crypto_simd mdio_devres fat snd_timer rfkill cryptd snd ecc typec rapl sysfillrect watchdog tpm_crb video k10temp
[ 4910.038592]  i2c_piix4 libphy libaes cdc_acm sysimgblt soundcore libarc4 thermal roles battery wmi i2c_hid_acpi ip6_tables tpm_tis i2c_hid tpm_tis_core joydev xt_conntrack tiny_power_button nf_conntrack i2c_designware_platform acpi_cpufreq evdev i2c_designware_core acpi_tad nf_defrag_ipv6 input_leds button ac led_class nf_defrag_ipv4 mac_hid serio_raw ip6t_rpfilter ipt_rpfilter xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat nf_tables sch_fq_codel libcrc32c nfnetlink ctr loop cpufreq_ondemand tun tap macvlan bridge stp llc kvm_amd ccp kvm drm irqbypass fuse backlight deflate i2c_core efi_pstore configfs efivarfs tpm rng_core dmi_sysfs ip_tables x_tables autofs4 hid_generic ext4 usbhid hid crc32c_generic crc16 mbcache jbd2 xhci_pci xhci_pci_renesas xhci_hcd nvme thunderbolt nvme_core atkbd usbcore libps2 vivaldi_fmap t10_pi crc32c_intel crc64_rocksoft crc64 crc_t10dif i8042 usb_common crct10dif_generic crct10dif_pclmul crct10dif_common rtc_cmos serio dm_mod dax
[ 4910.038636] CPU: 12 PID: 49361 Comm: kworker/u32:31 Tainted: G        W          6.2.10 #1-NixOS
[ 4910.038638] Hardware name: LENOVO 82UH/LNVNB161216, BIOS K9CN34WW 07/22/2022
[ 4910.038640] Workqueue: events_unbound async_run_entry_fn
[ 4910.038644] RIP: 0010:dm_suspend+0x1a6/0x1c0 [amdgpu]
[ 4910.038844] Code: 4c 89 e7 e8 fc eb 1f 00 48 89 ef e8 34 db 00 00 4c 89 f7 e8 0c bb ff ff e9 f0 fe ff ff 4c 89 e6 4c 89 ef e8 ac 15 20 00 eb d6 <0f> 0b e9 9b fe ff ff e8 9e 25 23 e6 66 66 2e 0f 1f 84 00 00 00 00
[ 4910.038845] RSP: 0018:ffffa8c94b3dfd10 EFLAGS: 00010282
[ 4910.038847] RAX: 0000000000000000 RBX: ffff8b198d218980 RCX: 0000000000000000
[ 4910.038848] RDX: 0000000000000000 RSI: ffffffffa816606a RDI: ffff8b198d200000
[ 4910.038848] RBP: ffff8b198d200000 R08: ffffffffa8857120 R09: 00000000a91c4786
[ 4910.038849] R10: ffffffffffffffff R11: ffffffffa8913138 R12: ffff8b198d200000
[ 4910.038850] R13: 0000000000000001 R14: ffff8b198d2169f8 R15: ffff8b198bdd00e8
[ 4910.038851] FS:  0000000000000000(0000) GS:ffff8b1cae900000(0000) knlGS:0000000000000000
[ 4910.038852] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 4910.038853] CR2: 00007f666627238c CR3: 000000019a410000 CR4: 0000000000750ee0
[ 4910.038854] PKRU: 55555554
[ 4910.038854] Call Trace:
[ 4910.038856]  <TASK>
[ 4910.038861]  amdgpu_device_ip_suspend_phase1+0x71/0xe0 [amdgpu]
[ 4910.038991]  amdgpu_device_suspend+0xc7/0x180 [amdgpu]
[ 4910.039120]  pci_pm_suspend+0x77/0x160
[ 4910.039124]  ? __pfx_pci_pm_suspend+0x10/0x10
[ 4910.039125]  dpm_run_callback+0x8c/0x1e0
[ 4910.039129]  __device_suspend+0xf1/0x4f0
[ 4910.039131]  async_suspend+0x1e/0x70
[ 4910.039132]  async_run_entry_fn+0x34/0x130
[ 4910.039135]  process_one_work+0x1c8/0x3c0
[ 4910.039138]  worker_thread+0x51/0x390
[ 4910.039141]  ? __pfx_worker_thread+0x10/0x10
[ 4910.039143]  kthread+0xed/0x120
[ 4910.039145]  ? __pfx_kthread+0x10/0x10
[ 4910.039147]  ret_from_fork+0x2c/0x50
[ 4910.039151]  </TASK>
[ 4910.039151] ---[ end trace 0000000000000000 ]---
[ 4910.354499] amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
[ 4910.354636] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
[ 4910.628795] [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* failed to halt cp gfx
[ 4910.629023] amdgpu 0000:03:00.0: amdgpu: SMU: response:0xFFFFFFFF for index:7 param:0x00000000 message:DisableAllSmuFeatures?
[ 4910.629026] amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
[ 4910.629029] amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
[ 4910.629030] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -121
[ 4910.629267] [drm:psp_ring_cmd_submit [amdgpu]] *ERROR* ring_buffer_start = 000000004f562829; ring_buffer_end = 00000000ce6a8326; write_frame = 0000000037103cdd
[ 4910.629412] [drm:psp_ring_cmd_submit [amdgpu]] *ERROR* write_frame is pointing to address out of bounds
[ 4910.629553] [drm:psp_suspend [amdgpu]] *ERROR* Failed to terminate tmr
[ 4910.629693] [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <psp> failed -22
[ 4911.502922] ACPI: EC: interrupt blocked
[ 4911.628687] nvme 0000:06:00.0: VC buffer not found in pci_save_vc_state
[ 4918.043441] ACPI: PM: Preparing to enter system sleep state S3
[ 4918.150834] ACPI: EC: event blocked
[ 4918.150837] ACPI: EC: EC stopped
[ 4918.150838] ACPI: PM: Saving platform NVS memory
[ 4918.152724] Disabling non-boot CPUs ...
[ 4918.155456] smpboot: CPU 1 is now offline
[ 4918.158258] smpboot: CPU 2 is now offline
[ 4918.160781] smpboot: CPU 3 is now offline
[ 4918.162921] smpboot: CPU 4 is now offline
[ 4918.165054] smpboot: CPU 5 is now offline
[ 4918.167262] smpboot: CPU 6 is now offline
[ 4918.169317] smpboot: CPU 7 is now offline
[ 4918.171267] smpboot: CPU 8 is now offline
[ 4918.173377] smpboot: CPU 9 is now offline
[ 4918.175415] smpboot: CPU 10 is now offline
[ 4918.177343] smpboot: CPU 11 is now offline
[ 4918.179173] smpboot: CPU 12 is now offline
[ 4918.180938] smpboot: CPU 13 is now offline
[ 4918.182786] smpboot: CPU 14 is now offline
[ 4918.183156] Spectre V2 : Update user space SMT mitigation: STIBP off
[ 4918.184414] smpboot: CPU 15 is now offline
[ 4918.185152] ACPI: PM: Low-level resume complete
[ 4918.185180] ACPI: EC: EC started
[ 4918.185181] ACPI: PM: Restoring platform NVS memory
[ 4918.186189] AMD-Vi: Virtual APIC enabled
[ 4918.186293] AMD-Vi: Virtual APIC enabled
[ 4918.186323] LVT offset 0 assigned for vector 0x400
[ 4918.186824] Enabling non-boot CPUs ...
[ 4918.186860] x86: Booting SMP configuration:
[ 4918.186861] smpboot: Booting Node 0 Processor 1 APIC 0x1
[ 4918.189459] ACPI: \_SB_.PLTF.C001: Found 3 idle states
[ 4918.189688] Spectre V2 : Update user space SMT mitigation: STIBP always-on
[ 4918.189695] CPU1 is up
[ 4918.189717] smpboot: Booting Node 0 Processor 2 APIC 0x2
[ 4918.192034] ACPI: \_SB_.PLTF.C002: Found 3 idle states
[ 4918.192261] CPU2 is up
[ 4918.192277] smpboot: Booting Node 0 Processor 3 APIC 0x3
[ 4918.194641] ACPI: \_SB_.PLTF.C003: Found 3 idle states
[ 4918.195010] CPU3 is up
[ 4918.195025] smpboot: Booting Node 0 Processor 4 APIC 0x4
[ 4918.197823] ACPI: \_SB_.PLTF.C004: Found 3 idle states
[ 4918.198133] CPU4 is up
[ 4918.198147] smpboot: Booting Node 0 Processor 5 APIC 0x5
[ 4918.200430] ACPI: \_SB_.PLTF.C005: Found 3 idle states
[ 4918.200880] CPU5 is up
[ 4918.200897] smpboot: Booting Node 0 Processor 6 APIC 0x6
[ 4918.203245] ACPI: \_SB_.PLTF.C006: Found 3 idle states
[ 4918.203618] CPU6 is up
[ 4918.203631] smpboot: Booting Node 0 Processor 7 APIC 0x7
[ 4918.205931] ACPI: \_SB_.PLTF.C007: Found 3 idle states
[ 4918.206480] CPU7 is up
[ 4918.206492] smpboot: Booting Node 0 Processor 8 APIC 0x8
[ 4918.208849] ACPI: \_SB_.PLTF.C008: Found 3 idle states
[ 4918.209310] CPU8 is up
[ 4918.209324] smpboot: Booting Node 0 Processor 9 APIC 0x9
[ 4918.211627] ACPI: \_SB_.PLTF.C009: Found 3 idle states
[ 4918.212275] CPU9 is up
[ 4918.212288] smpboot: Booting Node 0 Processor 10 APIC 0xa
[ 4918.214647] ACPI: \_SB_.PLTF.C00A: Found 3 idle states
[ 4918.215171] CPU10 is up
[ 4918.215186] smpboot: Booting Node 0 Processor 11 APIC 0xb
[ 4918.217487] ACPI: \_SB_.PLTF.C00B: Found 3 idle states
[ 4918.218262] CPU11 is up
[ 4918.218275] smpboot: Booting Node 0 Processor 12 APIC 0xc
[ 4918.220641] ACPI: \_SB_.PLTF.C00C: Found 3 idle states
[ 4918.221244] CPU12 is up
[ 4918.221257] smpboot: Booting Node 0 Processor 13 APIC 0xd
[ 4918.223568] ACPI: \_SB_.PLTF.C00D: Found 3 idle states
[ 4918.224434] CPU13 is up
[ 4918.224447] smpboot: Booting Node 0 Processor 14 APIC 0xe
[ 4918.226829] ACPI: \_SB_.PLTF.C00E: Found 3 idle states
[ 4918.227526] CPU14 is up
[ 4918.227539] smpboot: Booting Node 0 Processor 15 APIC 0xf
[ 4918.229872] ACPI: \_SB_.PLTF.C00F: Found 3 idle states
[ 4918.230820] CPU15 is up
[ 4918.233478] ACPI: PM: Waking up from system sleep state S3
[ 4918.235838] ACPI: EC: interrupt unblocked
[ 4918.568715] ACPI: EC: event unblocked
[ 4918.569313] [drm] PCIE GART of 1024M enabled (table at 0x000000F41FC00000).
[ 4918.569336] [drm] PSP is resuming...
[ 4918.572722] [drm] PCIE GART of 512M enabled (table at 0x00000082FEB00000).
[ 4918.572744] [drm] PSP is resuming...
[ 4918.586203] nvme nvme0: Shutdown timeout set to 10 seconds
[ 4918.589687] nvme nvme0: 16/0/0 default/read/poll queues
[ 4918.591528] [drm] reserve 0xa00000 from 0xf41e000000 for PSP TMR
[ 4918.736378] r8169 0000:05:00.0 enp5s0: Link is Down
[ 4918.813928] [drm:psp_hw_start [amdgpu]] *ERROR* PSP create ring failed!
[ 4918.814095] [drm:psp_resume [amdgpu]] *ERROR* PSP resume failed
[ 4918.814234] [drm:amdgpu_device_fw_loading [amdgpu]] *ERROR* resume of IP block <psp> failed -62
[ 4918.814356] amdgpu 0000:03:00.0: amdgpu: amdgpu_device_ip_resume failed (-62).
[ 4918.814358] amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
[ 4918.814364] amdgpu 0000:03:00.0: PM: failed to resume async: error -62
[ 4918.841629] amdgpu 0000:36:00.0: amdgpu: RAS: optional ras ta ucode is not available
[ 4918.852220] amdgpu 0000:36:00.0: amdgpu: RAP: optional rap ta ucode is not available
[ 4918.852222] amdgpu 0000:36:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[ 4918.852225] amdgpu 0000:36:00.0: amdgpu: SMU is resuming...
[ 4918.855407] amdgpu 0000:36:00.0: amdgpu: SMU is resumed successfully!
[ 4918.857102] [drm] DMUB hardware initialized: version=0x0400002E
[ 4918.919248] snd_hda_intel 0000:03:00.1: CORB reset timeout#2, CORBRP = 65535
[ 4919.723574] [drm] kiq ring mec 2 pipe 1 q 0
[ 4919.727297] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[ 4919.727803] [drm] JPEG decode initialized successfully.
[ 4919.727813] amdgpu 0000:36:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
[ 4919.727816] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[ 4919.727818] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[ 4919.727819] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
[ 4919.727820] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
[ 4919.727821] amdgpu 0000:36:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
[ 4919.727821] amdgpu 0000:36:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
[ 4919.727822] amdgpu 0000:36:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
[ 4919.727823] amdgpu 0000:36:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
[ 4919.727824] amdgpu 0000:36:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
[ 4919.727825] amdgpu 0000:36:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
[ 4919.727825] amdgpu 0000:36:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 1
[ 4919.727826] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 1
[ 4919.727827] amdgpu 0000:36:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 1
[ 4919.727828] amdgpu 0000:36:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 1
[ 4919.739549] OOM killer enabled.
[ 4919.739552] Restarting tasks ... done.
[ 4919.741941] random: crng reseeded on system resumption
[ 4919.890245] PM: suspend exit
```
