From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 00:45:58 +0000
Message-ID: <207109.c1366288016@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366288016
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem.

Built my NixOS config against the staging right after #206421 was merged because the latest staging failed in the middle of the build because of an unrelated package.

This is the shell.nix I am using to provision torch based on the commit you mentioned:
```nix
let
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/f6d4e98b49a52fe564b832e20527b527fa2c90a6.tar.gz";
  pkgs = import nixpkgs { };
in pkgs.mkShell {
  buildInputs = with pkgs; [ python3Packages.torchWithRocm ];
}

```
This is my Python prompt after nix-shell the shell.nix above
```shell
lucasew@whiterun ~/demo-hip-issue 0$ nix-shell
(shell:impure) lucasew@whiterun ~/demo-hip-issue 0$ python
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.tensor([[1,2],[3,4]]).to(torch.device('cuda')
... 
... )
Memory access fault by GPU node-1 (Agent handle: 0x7817470) on address 0x735d000. Reason: Unknown.
Aborted (imagem do núcleo gravada)
```
Whiterun is running https://github.com/lucasew/nixcfg/tree/811c58b6b9c743fab692fb3fc7817ded83974b6c

And this is what I got in the dmesg right  after I ran that Python snippet.
```
[  292.842655] gmc_v9_0_process_interrupt: 34 callbacks suppressed
[  292.842658] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:157 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842662] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842670] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00801031
[  292.842670] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: TCP (0x8)
[  292.842671] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x1
[  292.842672] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842672] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x3
[  292.842673] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842673] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842675] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842677] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842683] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842684] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842684] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842685] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842685] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842686] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842686] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842687] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842689] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842695] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842695] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842696] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842696] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842697] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842697] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842698] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842698] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842699] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842705] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842706] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842706] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842707] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842707] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842708] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842708] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842709] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842710] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842716] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842716] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842717] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842717] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842718] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842718] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842719] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842720] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842721] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842726] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842727] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842728] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842728] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842728] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842729] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842729] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842730] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842731] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842737] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842738] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842738] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842739] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842739] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842740] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842740] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842741] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842742] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842745] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842745] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842746] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842746] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842747] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842747] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842748] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842750] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842751] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842754] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842754] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842755] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842755] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842756] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842756] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842757] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  292.842758] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 5974 thread python pid 5974)
[  292.842759] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x000000000735d000 from IH client 0x1b (UTCL2)
[  292.842762] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  292.842763] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  292.842763] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  292.842764] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  292.842764] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  292.842765] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  292.842765] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  294.367109] ------------[ cut here ]------------
[  294.367112] WARNING: CPU: 10 PID: 5999 at kernel/workqueue.c:3083 __flush_work.isra.0+0x21f/0x230
[  294.367118] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill nls_iso8859_1 nls_cp437 vfat fat ip6_tables snd_hda_codec_realtek xt_conntrack nf_conntrack snd_hda_codec_generic nf_defrag_ipv6 ledtrig_audio led_class nf_defrag_ipv4 snd_hda_codec_hdmi snd_hda_intel snd_intel_dspcfg snd_intel_sdw_acpi ip6t_rpfilter intel_rapl_msr ipt_rpfilter snd_hda_codec edac_mce_amd edac_core wmi_bmof snd_hda_core intel_rapl_common xt_pkttype crc32_pclmul ghash_clmulni_intel evdev snd_hwdep mac_hid aesni_intel xt_LOG snd_pcm nf_log_syslog r8169 libaes crypto_simd cryptd xt_tcpudp sp5100_tco watchdog realtek nft_compat snd_timer rapl mdio_devres nft_counter snd k10temp i2c_piix4 libphy wmi soundcore video gpio_amdpt tiny_power_button gpio_generic pinctrl_amd button acpi_cpufreq nf_tables libcrc32c nfnetlink sch_fq_codel ctr atkbd libps2 serio loop veth bridge stp llc tun
[  294.367154]  vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd ccp rng_core kvm irqbypass fuse deflate efi_pstore pstore configfs efivarfs dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata usbcore nvme crc32c_intel scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  294.367178] CPU: 10 PID: 5999 Comm: python Tainted: G           O      5.15.83 #1-NixOS
[  294.367180] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  294.367181] RIP: 0010:__flush_work.isra.0+0x21f/0x230
[  294.367183] Code: 8b 4d 00 4c 8b 45 08 89 ca 48 c1 e9 04 83 e2 08 83 e1 0f 83 ca 02 89 c8 48 0f ba 6d 00 03 e9 13 ff ff ff 0f 0b e9 45 ff ff ff <0f> 0b 45 31 ed e9 3b ff ff ff e8 e2 31 81 00 66 90 0f 1f 44 00 00
[  294.367184] RSP: 0018:ffffb6b381d9fb28 EFLAGS: 00010246
[  294.367186] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000000
[  294.367186] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff953eb5a54718
[  294.367187] RBP: ffff953eb5a54718 R08: 0000000000000000 R09: ffffffff99650b50
[  294.367187] R10: 0000000000000000 R11: 0000000000000000 R12: ffff953eb5a54718
[  294.367188] R13: 0000000000000001 R14: 0000000000000003 R15: ffff953e98cb7bac
[  294.367189] FS:  0000000000000000(0000) GS:ffff95418e280000(0000) knlGS:0000000000000000
[  294.367190] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  294.367190] CR2: 00007fb0193dbff8 CR3: 00000001014b6000 CR4: 0000000000750ee0
[  294.367191] PKRU: 55555554
[  294.367192] Call Trace:
[  294.367194]  <TASK>
[  294.367196]  ? del_timer+0x55/0x80
[  294.367199]  __cancel_work_timer+0x11a/0x1b0
[  294.367201]  kfd_process_notifier_release+0x8b/0x160 [amdgpu]
[  294.367338]  __mmu_notifier_release+0x73/0x210
[  294.367342]  exit_mmap+0x1ad/0x1f0
[  294.367345]  ? delayacct_add_tsk+0x63/0x1b0
[  294.367347]  ? exit_robust_list+0x5c/0x140
[  294.367349]  ? __cond_resched+0x16/0x50
[  294.367351]  ? mutex_lock+0xe/0x30
[  294.367353]  mmput+0x5a/0x140
[  294.367356]  do_exit+0x2f0/0xa40
[  294.367357]  do_group_exit+0x33/0xa0
[  294.367358]  get_signal+0x14a/0x910
[  294.367360]  arch_do_signal_or_restart+0x101/0x730
[  294.367363]  ? do_send_sig_info+0x6b/0xc0
[  294.367364]  ? do_tkill+0x88/0xb0
[  294.367365]  exit_to_user_mode_prepare+0x10e/0x230
[  294.367367]  syscall_exit_to_user_mode+0x18/0x40
[  294.367369]  do_syscall_64+0x48/0x90
[  294.367371]  entry_SYSCALL_64_after_hwframe+0x61/0xcb
[  294.367373] RIP: 0033:0x7fb1e899cbc7
[  294.367389] Code: Unable to access opcode bytes at RIP 0x7fb1e899cb9d.
[  294.367389] RSP: 002b:00007fb0193deb30 EFLAGS: 00000246 ORIG_RAX: 00000000000000ea
[  294.367390] RAX: 0000000000000000 RBX: 000000000000176f RCX: 00007fb1e899cbc7
[  294.367391] RDX: 0000000000000006 RSI: 000000000000176f RDI: 0000000000001756
[  294.367392] RBP: 0000000001e90d08 R08: 00007fb0193df948 R09: 0000000000000020
[  294.367392] R10: 0000000000000008 R11: 0000000000000246 R12: 00007fb0193ded58
[  294.367393] R13: 0000000000000000 R14: 0000000000000006 R15: 0000000001e90d88
[  294.367394]  </TASK>
[  294.367394] ---[ end trace 511b8352d6af64c6 ]---
[  294.382835] ------------[ cut here ]------------
[  294.382836] WARNING: CPU: 10 PID: 1650 at drivers/gpu/drm/ttm/ttm_bo.c:409 ttm_bo_release+0x2db/0x300 [ttm]
[  294.382843] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill nls_iso8859_1 nls_cp437 vfat fat ip6_tables snd_hda_codec_realtek xt_conntrack nf_conntrack snd_hda_codec_generic nf_defrag_ipv6 ledtrig_audio led_class nf_defrag_ipv4 snd_hda_codec_hdmi snd_hda_intel snd_intel_dspcfg snd_intel_sdw_acpi ip6t_rpfilter intel_rapl_msr ipt_rpfilter snd_hda_codec edac_mce_amd edac_core wmi_bmof snd_hda_core intel_rapl_common xt_pkttype crc32_pclmul ghash_clmulni_intel evdev snd_hwdep mac_hid aesni_intel xt_LOG snd_pcm nf_log_syslog r8169 libaes crypto_simd cryptd xt_tcpudp sp5100_tco watchdog realtek nft_compat snd_timer rapl mdio_devres nft_counter snd k10temp i2c_piix4 libphy wmi soundcore video gpio_amdpt tiny_power_button gpio_generic pinctrl_amd button acpi_cpufreq nf_tables libcrc32c nfnetlink sch_fq_codel ctr atkbd libps2 serio loop veth bridge stp llc tun
[  294.382866]  vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd ccp rng_core kvm irqbypass fuse deflate efi_pstore pstore configfs efivarfs dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata usbcore nvme crc32c_intel scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  294.382882] CPU: 10 PID: 1650 Comm: kworker/10:3 Tainted: G        W  O      5.15.83 #1-NixOS
[  294.382883] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  294.382884] Workqueue: kfd_process_wq kfd_process_wq_release [amdgpu]
[  294.382993] RIP: 0010:ttm_bo_release+0x2db/0x300 [ttm]
[  294.382996] Code: e8 9a 46 2e d8 e9 bb fd ff ff 49 8b 7e 98 b9 30 75 00 00 31 d2 be 01 00 00 00 e8 a0 68 2e d8 49 8b 46 e8 eb 9e 48 89 e8 eb 99 <0f> 0b e9 46 fd ff ff e8 99 44 2e d8 e9 ed fe ff ff be 03 00 00 00
[  294.382997] RSP: 0018:ffffb6b381df7cb8 EFLAGS: 00010202
[  294.382998] RAX: 0000000000000001 RBX: ffffb6b381df7d00 RCX: 0000000080400035
[  294.382999] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff953eb5a531b8
[  294.382999] RBP: ffff953e8a285240 R08: ffff953eb5a531b8 R09: 0000000000000000
[  294.383000] R10: ffff953e9e038540 R11: 0000000000000000 R12: ffff953eaffb7e30
[  294.383000] R13: ffff953eb5a53058 R14: ffff953eb5a531b8 R15: dead000000000100
[  294.383001] FS:  0000000000000000(0000) GS:ffff95418e280000(0000) knlGS:0000000000000000
[  294.383002] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  294.383002] CR2: 00007fb0193dbff8 CR3: 000000004be10000 CR4: 0000000000750ee0
[  294.383003] PKRU: 55555554
[  294.383003] Call Trace:
[  294.383005]  <TASK>
[  294.383006]  amdgpu_bo_unref+0x1a/0x30 [amdgpu]
[  294.383071]  amdgpu_gem_object_free+0x30/0x50 [amdgpu]
[  294.383135]  amdgpu_amdkfd_gpuvm_free_memory_of_gpu+0x34f/0x3c0 [amdgpu]
[  294.383211]  kfd_process_device_free_bos+0x9d/0xe0 [amdgpu]
[  294.383281]  kfd_process_wq_release+0x20d/0x2d0 [amdgpu]
[  294.383348]  process_one_work+0x1f1/0x390
[  294.383351]  worker_thread+0x53/0x3e0
[  294.383352]  ? process_one_work+0x390/0x390
[  294.383353]  kthread+0x127/0x150
[  294.383354]  ? set_kthread_struct+0x50/0x50
[  294.383355]  ret_from_fork+0x22/0x30
[  294.383357]  </TASK>
[  294.383358] ---[ end trace 511b8352d6af64c7 ]---

```
And this is your script output:
```shell
(shell:impure) lucasew@whiterun ~/demo-hip-issue 0$ python test-pytorch
CUDA support: True (Should be "True")
CUDA version: None (Should be "None")
HIP version: 5.4.22802-0 (Should contain "5.4")
Current CUDA device ID: 0
Current CUDA device name: AMD Radeon Graphics (Should be AMD, not NVIDIA)
Segmentation fault (imagem do núcleo gravada)
```
