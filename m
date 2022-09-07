From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.nvidia.open segfaults
Date: Wed, 07 Sep 2022 09:51:51 +0000
Message-ID: <190111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190111
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s probably an upstream bug, but maybe it can be avoided by some configuration tweak, so reporting here.

### Describe the bug
`hardware.nvidia.open = true;` causes segfault in the kernel and X.org doesn’t start.

### Steps To Reproduce
Probably not reproducable, but
1. `hardware.nvidia.open = true;`
2. Rebuild and reboot

### Additional context
dmesg
```
Sep 07 12:33:53 think kernel: NVRM objClInitPcieChipset: *** Chipset Setup Function Error!
Sep 07 12:33:53 think kernel: BUG: unable to handle page fault for address: ffff9d6750970000
Sep 07 12:33:53 think kernel: #PF: supervisor write access in kernel mode
Sep 07 12:33:53 think kernel: #PF: error_code(0x0003) - permissions violation
Sep 07 12:33:53 think kernel: PGD 100000067 P4D 100000067 PUD 10019c067 PMD 13820f067 PTE 8000000127436161
Sep 07 12:33:53 think kernel: Oops: 0003 [#1] PREEMPT SMP NOPTI
Sep 07 12:33:53 think kernel: CPU: 6 PID: 4318 Comm: X Tainted: G           O      5.19.5 #1-NixOS
Sep 07 12:33:53 think kernel: Hardware name: LENOVO 20TH000KRT/20TH000KRT, BIOS N2VET26W (1.11 ) 11/16/2020
Sep 07 12:33:53 think kernel: RIP: 0010:memset_erms+0x9/0x20
Sep 07 12:33:53 think kernel: Code: 01 48 0f af c6 f3 48 ab 89 d1 f3 aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66 90 49 89 f9 40 88 f0 48 89 d1 <f3> aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66
Sep 07 12:33:53 think kernel: RSP: 0018:ffff9d67424538f8 EFLAGS: 00010286
Sep 07 12:33:53 think kernel: RAX: 0000000000000000 RBX: ffff9d6752027da8 RCX: 0000000000001000
Sep 07 12:33:53 think kernel: RDX: 0000000000001000 RSI: 0000000000000000 RDI: ffff9d6750970000
Sep 07 12:33:53 think kernel: RBP: ffff9d67424539e0 R08: ffff8b568604a000 R09: ffff9d6750970000
Sep 07 12:33:53 think kernel: R10: ffffffffc1b87bc6 R11: 0000000000000000 R12: ffff9d6750001000
Sep 07 12:33:53 think kernel: R13: 000000000000000d R14: ffff8b56c4adc020 R15: ffff8b56bc846020
Sep 07 12:33:53 think kernel: FS:  00007f8845fe7980(0000) GS:ffff8b5d9f580000(0000) knlGS:0000000000000000
Sep 07 12:33:53 think kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Sep 07 12:33:53 think kernel: CR2: ffff9d6750970000 CR3: 000000013f3fa003 CR4: 00000000007706e0
Sep 07 12:33:53 think kernel: PKRU: 55555554
Sep 07 12:33:53 think kernel: Call Trace:
Sep 07 12:33:53 think kernel:  <TASK>
Sep 07 12:33:53 think kernel:  kgspInitRm_IMPL+0x388/0x1000 [nvidia]
Sep 07 12:33:53 think kernel:  ? RmInitAdapter+0xf26/0x1a10 [nvidia]
Sep 07 12:33:53 think kernel:  ? _raw_spin_lock_irqsave+0x24/0x60
Sep 07 12:33:53 think kernel:  ? preempt_count_add+0x70/0xa0
Sep 07 12:33:53 think kernel:  ? _raw_spin_lock_irqsave+0x24/0x60
Sep 07 12:33:53 think kernel:  ? up+0x12/0x60
Sep 07 12:33:53 think kernel:  ? _raw_spin_unlock_irqrestore+0x23/0x40
Sep 07 12:33:53 think kernel:  ? rm_init_adapter+0xbd/0xd0 [nvidia]
Sep 07 12:33:53 think kernel:  ? nv_open_device+0x231/0x8c0 [nvidia]
Sep 07 12:33:53 think kernel:  ? nvidia_open+0x2e4/0x5b0 [nvidia]
Sep 07 12:33:53 think kernel:  ? nvidia_frontend_open+0x50/0xa0 [nvidia]
Sep 07 12:33:53 think kernel:  ? chrdev_open+0xc0/0x250
Sep 07 12:33:53 think kernel:  ? cdev_device_add+0x90/0x90
Sep 07 12:33:53 think kernel:  ? do_dentry_open+0x14c/0x380
Sep 07 12:33:53 think kernel:  ? path_openat+0xbff/0x1200
Sep 07 12:33:53 think kernel:  ? do_filp_open+0xb2/0x160
Sep 07 12:33:53 think kernel:  ? do_sys_openat2+0x9a/0x160
Sep 07 12:33:53 think kernel:  ? __x64_sys_openat+0x53/0xa0
Sep 07 12:33:53 think kernel:  ? do_syscall_64+0x38/0x90
Sep 07 12:33:53 think kernel:  ? entry_SYSCALL_64_after_hwframe+0x63/0xcd
Sep 07 12:33:53 think kernel:  </TASK>
Sep 07 12:33:53 think kernel: Modules linked in: snd_ctl_led snd_soc_skl_hda_dsp snd_soc_intel_hda_dsp_common snd_soc_hdac_hdmi snd_sof_probes cmac algif_hash algif_skcipher af_alg xt_multiport xt_nat xt_addrtype xt_mark nft_chain_nat xt_MASQUERADE nf_nat af_packet xt_comment veth snd_hda_codec_realtek snd_hda_codec_generic wireguard curve25519_x86_64 libchacha20poly1305 chacha_x86_64 poly1305_x86_64 libcurve25519_generic libchacha ip6_udp_tunnel udp_tunnel ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 overlay xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat bnep msr nf_tables nfnetlink sch_fq_codel uinput nvidia_uvm(O) joydev mousedev nvidia_drm(O) snd_soc_dmic snd_sof_pci_intel_cnl snd_sof_intel_hda_common snd_soc_hdac_hda nvidia_modeset(O) soundwire_intel soundwire_generic_allocation soundwire_cadence snd_sof_intel_hda snd_sof_pci snd_sof_xtensa_dsp snd_sof snd_sof_utils iwlmvm soundwire_bus nvidia(O) snd_soc_skl mac80211 snd_soc_sst_ipc i915 cmdlinepart snd_soc_sst_dsp
Sep 07 12:33:53 think kernel:  iTCO_wdt snd_hda_ext_core intel_pmc_bxt spi_nor snd_soc_acpi_intel_match watchdog snd_soc_acpi mtd mfd_core ee1004 libarc4 mei_pxp mei_hdcp think_lmi intel_rapl_msr snd_soc_core sparse_keymap intel_wmi_thunderbolt wmi_bmof firmware_attributes_class snd_hda_codec_hdmi snd_compress ac97_bus btusb snd_pcm_dmaengine iwlwifi drm_buddy btrtl snd_hda_intel uvcvideo ttm snd_intel_dspcfg btbcm intel_tcc_cooling x86_pkg_temp_thermal intel_powerclamp videobuf2_vmalloc btintel snd_intel_sdw_acpi coretemp videobuf2_memops crc32_pclmul snd_hda_codec drm_display_helper videobuf2_v4l2 iwlmei btmtk ghash_clmulni_intel videobuf2_common rapl intel_cstate processor_thermal_device_pci_legacy cec snd_hda_core thinkpad_acpi bluetooth psmouse cfg80211 deflate processor_thermal_device hid_xpadneo(O) intel_uncore snd_hwdep processor_thermal_rfim nvram drm_kms_helper intel_gtt thunderbolt serio_raw efi_pstore processor_thermal_mbox spi_intel_pci i2c_i801 i2c_algo_bit platform_profile
Sep 07 12:33:53 think kernel:  processor_thermal_rapl snd_pcm spi_intel ledtrig_audio videodev i2c_smbus ecdh_generic fb_sys_fops snd_timer ff_memless intel_rapl_common evdev rfkill ctr ecc syscopyarea sysfillrect mei_me snd mc tpm_crb ucsi_acpi crc16 mei mac_hid sysimgblt intel_soc_dts_iosf loop intel_pch_thermal soundcore battery cpufreq_powersave typec_ucsi tun int3403_thermal typec int340x_thermal_zone tpm_tis tap ac thermal tpm_tis_core roles wmi macvlan tiny_power_button video pinctrl_cannonlake bridge int3400_thermal intel_pmc_core acpi_thermal_rel acpi_pad button acpi_tad stp llc kvm_intel kvm drm agpgart backlight fuse irqbypass i2c_core pstore configfs efivarfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core hid_generic sdhci_pci input_leds nvme atkbd cqhci libps2 xhci_pci sdhci vivaldi_fmap xhci_pci_renesas nvme_core xhci_hcd aesni_intel mmc_core t10_pi libaes crypto_simd cryptd crc64_rocksoft crc64 rtc_cmos crc_t10dif crct10dif_generic
Sep 07 12:33:53 think kernel:  crct10dif_pclmul led_class crct10dif_common i8042 serio btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq zstd_compress dm_snapshot dm_bufio dm_mod dax usbhid hid usbcore usb_common nls_iso8859_1 nls_cp437 vfat fat
Sep 07 12:33:53 think kernel: CR2: ffff9d6750970000
Sep 07 12:33:53 think kernel: ---[ end trace 0000000000000000 ]---
Sep 07 12:33:53 think kernel: RIP: 0010:memset_erms+0x9/0x20
Sep 07 12:33:53 think kernel: Code: 01 48 0f af c6 f3 48 ab 89 d1 f3 aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66 90 49 89 f9 40 88 f0 48 89 d1 <f3> aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66
Sep 07 12:33:53 think kernel: RSP: 0018:ffff9d67424538f8 EFLAGS: 00010286
Sep 07 12:33:53 think kernel: RAX: 0000000000000000 RBX: ffff9d6752027da8 RCX: 0000000000001000
Sep 07 12:33:53 think kernel: RDX: 0000000000001000 RSI: 0000000000000000 RDI: ffff9d6750970000
Sep 07 12:33:53 think kernel: RBP: ffff9d67424539e0 R08: ffff8b568604a000 R09: ffff9d6750970000
Sep 07 12:33:53 think kernel: R10: ffffffffc1b87bc6 R11: 0000000000000000 R12: ffff9d6750001000
Sep 07 12:33:53 think kernel: R13: 000000000000000d R14: ffff8b56c4adc020 R15: ffff8b56bc846020
Sep 07 12:33:53 think kernel: FS:  00007f8845fe7980(0000) GS:ffff8b5d9f580000(0000) knlGS:0000000000000000
Sep 07 12:33:53 think kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Sep 07 12:33:53 think kernel: CR2: ffff9d6750970000 CR3: 000000013f3fa003 CR4: 00000000007706e0
Sep 07 12:33:53 think kernel: PKRU: 55555554
Sep 07 12:33:53 think kernel: general protection fault, probably for non-canonical address 0x666600000dcbe95c: 0000 [#2] PREEMPT SMP NOPTI
Sep 07 12:33:53 think kernel: CPU: 0 PID: 4318 Comm: X Tainted: G      D    O      5.19.5 #1-NixOS
Sep 07 12:33:53 think kernel: Hardware name: LENOVO 20TH000KRT/20TH000KRT, BIOS N2VET26W (1.11 ) 11/16/2020
Sep 07 12:33:53 think kernel: RIP: 0010:_mapInsertBase+0x3c/0x320 [nvidia]
Sep 07 12:33:53 think kernel: Code: 48 63 47 08 48 01 d0 48 8b 17 48 85 d2 75 1b e9 3b 02 00 00 66 2e 0f 1f 84 00 00 00 00 00 48 8b 4a 10 48 85 c9 74 17 48 89 ca <48> 39 32 77 ef 0f 83 09 02 00 00 48 8b 4a 18 48 85 c9 75 e9 48 89
Sep 07 12:33:53 think kernel: RSP: 0018:ffff9d6742453d30 EFLAGS: 00010006
Sep 07 12:33:53 think kernel: RAX: ffff9d6742453da0 RBX: ffffffffc1adee49 RCX: 666600000dcbe95c
Sep 07 12:33:53 think kernel: RDX: 666600000dcbe95c RSI: 00000000000010de RDI: ffffffffc1dec438
Sep 07 12:33:53 think kernel: RBP: ffff9d6742453d48 R08: 0000000000000000 R09: 0000000000000008
Sep 07 12:33:53 think kernel: R10: ffff9d6742453e90 R11: ffff8b5689f6d610 R12: ffff9d6742453d60
Sep 07 12:33:53 think kernel: R13: ffffffffc1ded320 R14: ffffffffc1de8ce0 R15: ffff8b56b8c087d8
Sep 07 12:33:53 think kernel: FS:  0000000000000000(0000) GS:ffff8b5d9f400000(0000) knlGS:0000000000000000
Sep 07 12:33:53 think kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Sep 07 12:33:53 think kernel: CR2: 00007fbfa242d444 CR3: 00000001b4210002 CR4: 00000000007706f0
Sep 07 12:33:53 think kernel: PKRU: 55555554
Sep 07 12:33:53 think kernel: Call Trace:
Sep 07 12:33:53 think kernel:  <TASK>
Sep 07 12:33:53 think kernel:  ? threadStateInit+0xcd/0x1c0 [nvidia]
Sep 07 12:33:53 think kernel:  ? rm_cleanup_file_private+0x49/0x150 [nvidia]
Sep 07 12:33:53 think kernel:  ? nvidia_close+0x155/0x2d0 [nvidia]
Sep 07 12:33:53 think kernel:  ? nvidia_frontend_close+0x28/0x50 [nvidia]
Sep 07 12:33:53 think kernel:  ? __fput+0x89/0x240
Sep 07 12:33:53 think kernel:  ? task_work_run+0x59/0x90
Sep 07 12:33:53 think kernel:  ? do_exit+0x325/0xac0
Sep 07 12:33:53 think kernel:  ? make_task_dead+0x51/0x60
Sep 07 12:33:53 think kernel:  ? rewind_stack_and_make_dead+0x17/0x20
Sep 07 12:33:53 think kernel:  </TASK>
Sep 07 12:33:53 think kernel: Modules linked in: snd_ctl_led snd_soc_skl_hda_dsp snd_soc_intel_hda_dsp_common snd_soc_hdac_hdmi snd_sof_probes cmac algif_hash algif_skcipher af_alg xt_multiport xt_nat xt_addrtype xt_mark nft_chain_nat xt_MASQUERADE nf_nat af_packet xt_comment veth snd_hda_codec_realtek snd_hda_codec_generic wireguard curve25519_x86_64 libchacha20poly1305 chacha_x86_64 poly1305_x86_64 libcurve25519_generic libchacha ip6_udp_tunnel udp_tunnel ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 overlay xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat bnep msr nf_tables nfnetlink sch_fq_codel uinput nvidia_uvm(O) joydev mousedev nvidia_drm(O) snd_soc_dmic snd_sof_pci_intel_cnl snd_sof_intel_hda_common snd_soc_hdac_hda nvidia_modeset(O) soundwire_intel soundwire_generic_allocation soundwire_cadence snd_sof_intel_hda snd_sof_pci snd_sof_xtensa_dsp snd_sof snd_sof_utils iwlmvm soundwire_bus nvidia(O) snd_soc_skl mac80211 snd_soc_sst_ipc i915 cmdlinepart snd_soc_sst_dsp
Sep 07 12:33:53 think kernel:  iTCO_wdt snd_hda_ext_core intel_pmc_bxt spi_nor snd_soc_acpi_intel_match watchdog snd_soc_acpi mtd mfd_core ee1004 libarc4 mei_pxp mei_hdcp think_lmi intel_rapl_msr snd_soc_core sparse_keymap intel_wmi_thunderbolt wmi_bmof firmware_attributes_class snd_hda_codec_hdmi snd_compress ac97_bus btusb snd_pcm_dmaengine iwlwifi drm_buddy btrtl snd_hda_intel uvcvideo ttm snd_intel_dspcfg btbcm intel_tcc_cooling x86_pkg_temp_thermal intel_powerclamp videobuf2_vmalloc btintel snd_intel_sdw_acpi coretemp videobuf2_memops crc32_pclmul snd_hda_codec drm_display_helper videobuf2_v4l2 iwlmei btmtk ghash_clmulni_intel videobuf2_common rapl intel_cstate processor_thermal_device_pci_legacy cec snd_hda_core thinkpad_acpi bluetooth psmouse cfg80211 deflate processor_thermal_device hid_xpadneo(O) intel_uncore snd_hwdep processor_thermal_rfim nvram drm_kms_helper intel_gtt thunderbolt serio_raw efi_pstore processor_thermal_mbox spi_intel_pci i2c_i801 i2c_algo_bit platform_profile
Sep 07 12:33:53 think kernel:  processor_thermal_rapl snd_pcm spi_intel ledtrig_audio videodev i2c_smbus ecdh_generic fb_sys_fops snd_timer ff_memless intel_rapl_common evdev rfkill ctr ecc syscopyarea sysfillrect mei_me snd mc tpm_crb ucsi_acpi crc16 mei mac_hid sysimgblt intel_soc_dts_iosf loop intel_pch_thermal soundcore battery cpufreq_powersave typec_ucsi tun int3403_thermal typec int340x_thermal_zone tpm_tis tap ac thermal tpm_tis_core roles wmi macvlan tiny_power_button video pinctrl_cannonlake bridge int3400_thermal intel_pmc_core acpi_thermal_rel acpi_pad button acpi_tad stp llc kvm_intel kvm drm agpgart backlight fuse irqbypass i2c_core pstore configfs efivarfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core hid_generic sdhci_pci input_leds nvme atkbd cqhci libps2 xhci_pci sdhci vivaldi_fmap xhci_pci_renesas nvme_core xhci_hcd aesni_intel mmc_core t10_pi libaes crypto_simd cryptd crc64_rocksoft crc64 rtc_cmos crc_t10dif crct10dif_generic
Sep 07 12:33:53 think kernel:  crct10dif_pclmul led_class crct10dif_common i8042 serio btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq zstd_compress dm_snapshot dm_bufio dm_mod dax usbhid hid usbcore usb_common nls_iso8859_1 nls_cp437 vfat fat
Sep 07 12:33:53 think kernel: ---[ end trace 0000000000000000 ]---
Sep 07 12:33:53 think kernel: RIP: 0010:memset_erms+0x9/0x20
Sep 07 12:33:53 think kernel: Code: 01 48 0f af c6 f3 48 ab 89 d1 f3 aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66 90 49 89 f9 40 88 f0 48 89 d1 <f3> aa 4c 89 c8 c3 cc cc cc cc 66 66 2e 0f 1f 84 00 00 00 00 00 66
Sep 07 12:33:53 think kernel: RSP: 0018:ffff9d67424538f8 EFLAGS: 00010286
Sep 07 12:33:53 think kernel: RAX: 0000000000000000 RBX: ffff9d6752027da8 RCX: 0000000000001000
Sep 07 12:33:53 think kernel: RDX: 0000000000001000 RSI: 0000000000000000 RDI: ffff9d6750970000
Sep 07 12:33:53 think kernel: RBP: ffff9d67424539e0 R08: ffff8b568604a000 R09: ffff9d6750970000
Sep 07 12:33:53 think kernel: R10: ffffffffc1b87bc6 R11: 0000000000000000 R12: ffff9d6750001000
Sep 07 12:33:53 think kernel: R13: 000000000000000d R14: ffff8b56c4adc020 R15: ffff8b56bc846020
Sep 07 12:33:53 think kernel: FS:  0000000000000000(0000) GS:ffff8b5d9f400000(0000) knlGS:0000000000000000
Sep 07 12:33:53 think kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Sep 07 12:33:53 think kernel: CR2: 00007fbfa242d444 CR3: 00000001b4210002 CR4: 00000000007706f0
Sep 07 12:33:53 think kernel: PKRU: 55555554
Sep 07 12:33:53 think kernel: note: X[4318] exited with preempt_count 1
Sep 07 12:33:53 think kernel: Fixing recursive fault but reboot is needed!
Sep 07 12:33:53 think kernel: BUG: scheduling while atomic: X/4318/0x00000000
Sep 07 12:33:53 think kernel: Modules linked in: snd_ctl_led snd_soc_skl_hda_dsp snd_soc_intel_hda_dsp_common snd_soc_hdac_hdmi snd_sof_probes cmac algif_hash algif_skcipher af_alg xt_multiport xt_nat xt_addrtype xt_mark nft_chain_nat xt_MASQUERADE nf_nat af_packet xt_comment veth snd_hda_codec_realtek snd_hda_codec_generic wireguard curve25519_x86_64 libchacha20poly1305 chacha_x86_64 poly1305_x86_64 libcurve25519_generic libchacha ip6_udp_tunnel udp_tunnel ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 overlay xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat bnep msr nf_tables nfnetlink sch_fq_codel uinput nvidia_uvm(O) joydev mousedev nvidia_drm(O) snd_soc_dmic snd_sof_pci_intel_cnl snd_sof_intel_hda_common snd_soc_hdac_hda nvidia_modeset(O) soundwire_intel soundwire_generic_allocation soundwire_cadence snd_sof_intel_hda snd_sof_pci snd_sof_xtensa_dsp snd_sof snd_sof_utils iwlmvm soundwire_bus nvidia(O) snd_soc_skl mac80211 snd_soc_sst_ipc i915 cmdlinepart snd_soc_sst_dsp
Sep 07 12:33:53 think kernel:  iTCO_wdt snd_hda_ext_core intel_pmc_bxt spi_nor snd_soc_acpi_intel_match watchdog snd_soc_acpi mtd mfd_core ee1004 libarc4 mei_pxp mei_hdcp think_lmi intel_rapl_msr snd_soc_core sparse_keymap intel_wmi_thunderbolt wmi_bmof firmware_attributes_class snd_hda_codec_hdmi snd_compress ac97_bus btusb snd_pcm_dmaengine iwlwifi drm_buddy btrtl snd_hda_intel uvcvideo ttm snd_intel_dspcfg btbcm intel_tcc_cooling x86_pkg_temp_thermal intel_powerclamp videobuf2_vmalloc btintel snd_intel_sdw_acpi coretemp videobuf2_memops crc32_pclmul snd_hda_codec drm_display_helper videobuf2_v4l2 iwlmei btmtk ghash_clmulni_intel videobuf2_common rapl intel_cstate processor_thermal_device_pci_legacy cec snd_hda_core thinkpad_acpi bluetooth psmouse cfg80211 deflate processor_thermal_device hid_xpadneo(O) intel_uncore snd_hwdep processor_thermal_rfim nvram drm_kms_helper intel_gtt thunderbolt serio_raw efi_pstore processor_thermal_mbox spi_intel_pci i2c_i801 i2c_algo_bit platform_profile
Sep 07 12:33:53 think kernel:  processor_thermal_rapl snd_pcm spi_intel ledtrig_audio videodev i2c_smbus ecdh_generic fb_sys_fops snd_timer ff_memless intel_rapl_common evdev rfkill ctr ecc syscopyarea sysfillrect mei_me snd mc tpm_crb ucsi_acpi crc16 mei mac_hid sysimgblt intel_soc_dts_iosf loop intel_pch_thermal soundcore battery cpufreq_powersave typec_ucsi tun int3403_thermal typec int340x_thermal_zone tpm_tis tap ac thermal tpm_tis_core roles wmi macvlan tiny_power_button video pinctrl_cannonlake bridge int3400_thermal intel_pmc_core acpi_thermal_rel acpi_pad button acpi_tad stp llc kvm_intel kvm drm agpgart backlight fuse irqbypass i2c_core pstore configfs efivarfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core hid_generic sdhci_pci input_leds nvme atkbd cqhci libps2 xhci_pci sdhci vivaldi_fmap xhci_pci_renesas nvme_core xhci_hcd aesni_intel mmc_core t10_pi libaes crypto_simd cryptd crc64_rocksoft crc64 rtc_cmos crc_t10dif crct10dif_generic
Sep 07 12:33:53 think kernel:  crct10dif_pclmul led_class crct10dif_common i8042 serio btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq zstd_compress dm_snapshot dm_bufio dm_mod dax usbhid hid usbcore usb_common nls_iso8859_1 nls_cp437 vfat fat
Sep 07 12:33:53 think kernel: Preemption disabled at:
Sep 07 12:33:53 think kernel: [<0000000000000000>] 0x0
Sep 07 12:33:53 think kernel: CPU: 0 PID: 4318 Comm: X Tainted: G      D    O      5.19.5 #1-NixOS
Sep 07 12:33:53 think kernel: Hardware name: LENOVO 20TH000KRT/20TH000KRT, BIOS N2VET26W (1.11 ) 11/16/2020
Sep 07 12:33:53 think kernel: Call Trace:
Sep 07 12:33:53 think kernel:  <TASK>
Sep 07 12:33:53 think kernel:  dump_stack_lvl+0x45/0x5e
Sep 07 12:33:53 think kernel:  __schedule_bug.cold+0x81/0x8f
Sep 07 12:33:53 think kernel:  __schedule+0xd6d/0x10d0
Sep 07 12:33:53 think kernel:  ? __wake_up_klogd.part.0+0x56/0x80
Sep 07 12:33:53 think kernel:  ? vprintk_emit+0x95/0x230
Sep 07 12:33:53 think kernel:  ? _printk+0x58/0x73
Sep 07 12:33:53 think kernel:  do_task_dead+0x3f/0x50
Sep 07 12:33:53 think kernel:  make_task_dead.cold+0x51/0xab
Sep 07 12:33:53 think kernel:  rewind_stack_and_make_dead+0x17/0x20
Sep 07 12:33:53 think kernel: RIP: 0033:0x7f88464ec348
Sep 07 12:33:53 think kernel: Code: Unable to access opcode bytes at RIP 0x7f88464ec31e.
Sep 07 12:33:53 think kernel: RSP: 002b:00007ffd1f3625b0 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
Sep 07 12:33:53 think kernel: RAX: ffffffffffffffda RBX: 0000000000080002 RCX: 00007f88464ec348
Sep 07 12:33:53 think kernel: RDX: 0000000000080002 RSI: 00007ffd1f362650 RDI: 00000000ffffff9c
Sep 07 12:33:53 think kernel: RBP: 00007ffd1f362650 R08: cccccccccccccccd R09: 0000000000000000
Sep 07 12:33:53 think kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
Sep 07 12:33:53 think kernel: R13: 00007ffd1f36276c R14: 00007f88459f38a0 R15: 00007f88459f38a0
Sep 07 12:33:53 think kernel:  </TASK>
```
### Notify maintainers

Probably @NickCao.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.5, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/8x9s4zv7dzmwxmm8lhsxk3nf8lxlh52q-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190111
