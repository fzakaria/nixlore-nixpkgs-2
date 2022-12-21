From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 21 Dec 2022 16:38:28 +0000
Message-ID: <207109.c1361643706@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1361643706
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I see, a Ryzen 5600G has a Vega GPU (gfx9), so I’m not surprised that everything crashes when you force gfx10.3 behavior – two generations later – with `HSA_OVERRIDE_GFX_VERSION=10.3.0` :) It seems to be a gfx90c card, so `HSA_OVERRIDE_GFX_VERSION=9.0.12` should be more correct.

About this generation thing I have no idea what I am doing xD just saw people mentioning this on the Internet and decided to try.

> Can you use the hip from nixos-unstable and tell me if it still gives you that error? Looking through my PRs concerning the ROCm packages I can't find anything that could cause this aside from possibly #206421, and that's not in master yet. Also try using hip from staging (#206421) if you can, see if that works. From what I can see, you're using a docker container and that should have it's own hip, which may be the problem instead of nixpkg's hip.

Switched to [latest unstable rn](https://github.com/lucasew/nixcfg/tree/ce515cfe33bc93b54106a0d2cb6f13de8aa35535)

- Both `HSA_OVERRIDE_GFX_VERSION=9.0.12` and `HSA_OVERRIDE_GFX_VERSION=9.0.0`
```
>>> import torch
"hipErrorNoBinaryForGpu: Unable to find code object for all current devices!"
Aborted (core dumped)

```
- `HSA_OVERRIDE_GFX_VERSION=10.3.0`
```
[  306.174866] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174872] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174879] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x008012B1
[  306.174881] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: SQC (inst) (0x9)
[  306.174882] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x1
[  306.174883] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174884] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0xb
[  306.174885] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174886] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174889] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174891] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174898] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174899] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174900] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174901] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174902] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174903] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174904] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174906] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174907] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174914] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174915] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174916] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174917] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174918] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174918] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174919] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174922] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174924] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174931] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174931] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174932] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174933] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174934] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174935] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174936] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174937] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174939] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174945] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174946] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174947] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174948] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174949] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174950] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174951] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174952] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174954] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174960] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174961] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174962] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174963] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174964] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174965] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174965] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174967] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174968] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174975] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174976] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174977] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174977] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174978] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174979] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174980] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  306.174981] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32771, for process python pid 2315 thread python pid 2315)
[  306.174983] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  306.174989] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  306.174990] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  306.174991] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  306.174992] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  306.174993] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  306.174994] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  306.174995] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  310.174910] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  310.174915] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 4, err_type 2
[  310.174918] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 4, err_type 2
[  310.174919] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 4, err_type 2
[  310.174920] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 4, err_type 2
[  310.174921] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 3, err_type 2
[  310.174922] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 3, err_type 2
[  310.174923] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 6, err_type 2
[  310.174923] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 6, err_type 2
[  310.174924] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 6, err_type 2
[  310.174925] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 6, err_type 2
[  310.174926] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 5, err_type 2
[  310.174927] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 5, err_type 2
[  310.174927] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 5, err_type 2
[  310.174928] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 5, err_type 2
[  310.174929] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 3, err_type 2
[  310.174930] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 3, err_type 2
[  310.174931] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 2, err_type 2
[  310.174931] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 2, err_type 2
[  310.174932] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 2, err_type 2
[  310.174933] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 2, err_type 2
[  310.174934] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 1, err_type 2
[  310.174935] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 1, err_type 2
[  310.174936] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 1, err_type 2
[  310.174936] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 1, err_type 2
[  310.174937] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 0, err_type 2
[  310.174938] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 0, err_type 2
[  310.174939] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 0, err_type 2
[  310.174940] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 0, err_type 2
[  312.816528] ------------[ cut here ]------------
[  312.816531] WARNING: CPU: 2 PID: 2329 at kernel/workqueue.c:3083 __flush_work.isra.0+0x21f/0x230
[  312.816537] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill nls_iso8859_1 nls_cp437 vfat fat ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 snd_hda_codec_realtek ip6t_rpfilter ipt_rpfilter snd_hda_codec_generic ledtrig_audio led_class snd_hda_codec_hdmi xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat snd_hda_intel snd_intel_dspcfg nft_counter intel_rapl_msr snd_intel_sdw_acpi snd_hda_codec edac_mce_amd evdev wmi_bmof mac_hid edac_core intel_rapl_common snd_hda_core crc32_pclmul ghash_clmulni_intel aesni_intel snd_hwdep snd_pcm libaes crypto_simd r8169 cryptd nf_tables rapl realtek snd_timer libcrc32c mdio_devres sp5100_tco watchdog snd sch_fq_codel nfnetlink libphy soundcore k10temp i2c_piix4 video gpio_amdpt gpio_generic pinctrl_amd tiny_power_button wmi acpi_cpufreq button ctr atkbd libps2 serio loop veth bridge stp llc tun
[  312.816570]  vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd ccp rng_core kvm irqbypass fuse deflate efi_pstore pstore configfs efivarfs dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata nvme usbcore crc32c_intel scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  312.816595] CPU: 2 PID: 2329 Comm: python Tainted: G        W  O      5.15.83 #1-NixOS
[  312.816597] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  312.816598] RIP: 0010:__flush_work.isra.0+0x21f/0x230
[  312.816600] Code: 8b 4d 00 4c 8b 45 08 89 ca 48 c1 e9 04 83 e2 08 83 e1 0f 83 ca 02 89 c8 48 0f ba 6d 00 03 e9 13 ff ff ff 0f 0b e9 45 ff ff ff <0f> 0b 45 31 ed e9 3b ff ff ff e8 e2 31 81 00 66 90 0f 1f 44 00 00
[  312.816601] RSP: 0018:ffffb14001cb7b28 EFLAGS: 00010246
[  312.816602] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000000
[  312.816603] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff92872a69ab18
[  312.816604] RBP: ffff92872a69ab18 R08: 0000000000000000 R09: ffffffff96450b50
[  312.816604] R10: 0000000000000000 R11: 0000000000000000 R12: ffff92872a69ab18
[  312.816605] R13: 0000000000000001 R14: 0000000000000003 R15: ffff928705e5272c
[  312.816606] FS:  0000000000000000(0000) GS:ffff928a0e280000(0000) knlGS:0000000000000000
[  312.816606] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  312.816607] CR2: 0000000000d133a0 CR3: 000000012388a000 CR4: 0000000000750ee0
[  312.816608] PKRU: 55555554
[  312.816609] Call Trace:
[  312.816611]  <TASK>
[  312.816614]  ? del_timer+0x55/0x80
[  312.816617]  __cancel_work_timer+0x11a/0x1b0
[  312.816619]  kfd_process_notifier_release+0x8b/0x160 [amdgpu]
[  312.816786]  __mmu_notifier_release+0x73/0x210
[  312.816790]  exit_mmap+0x1ad/0x1f0
[  312.816793]  ? delayacct_add_tsk+0x63/0x1b0
[  312.816795]  ? exit_robust_list+0x5c/0x140
[  312.816796]  ? __cond_resched+0x16/0x50
[  312.816799]  ? mutex_lock+0xe/0x30
[  312.816800]  mmput+0x5a/0x140
[  312.816802]  do_exit+0x2f0/0xa40
[  312.816805]  do_group_exit+0x33/0xa0
[  312.816806]  get_signal+0x14a/0x910
[  312.816808]  arch_do_signal_or_restart+0x101/0x730
[  312.816810]  ? do_send_sig_info+0x6b/0xc0
[  312.816812]  ? do_tkill+0x88/0xb0
[  312.816813]  exit_to_user_mode_prepare+0x10e/0x230
[  312.816815]  syscall_exit_to_user_mode+0x18/0x40
[  312.816826]  do_syscall_64+0x48/0x90
[  312.816829]  entry_SYSCALL_64_after_hwframe+0x61/0xcb
[  312.816831] RIP: 0033:0x7fd93b15d00b
[  312.816848] Code: Unable to access opcode bytes at RIP 0x7fd93b15cfe1.
[  312.816849] RSP: 002b:00007fd71fc46b20 EFLAGS: 00000246 ORIG_RAX: 000000000000000e
[  312.816850] RAX: 0000000000000000 RBX: 00007fd71fc47700 RCX: 00007fd93b15d00b
[  312.816851] RDX: 0000000000000000 RSI: 00007fd71fc46b20 RDI: 0000000000000002
[  312.816851] RBP: 00007fd71fc46e30 R08: 0000000000000000 R09: 00007fd71fc46b20
[  312.816852] R10: 0000000000000008 R11: 0000000000000246 R12: 000055c4de1234d0
[  312.816852] R13: 0000000000000000 R14: 00007fd71fc46dd0 R15: 0000000000000003
[  312.816853]  </TASK>
[  312.816854] ---[ end trace 25d048475f484f4d ]---
[  316.816865] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  316.816869] amdgpu: Resetting wave fronts (cpsch) on dev 00000000a08df1ec
[  368.819686] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  368.819692] amdgpu: Failed to evict process queues
[  368.819693] amdgpu: Failed to evict queues of pasid 0x8003
[  368.819712] ------------[ cut here ]------------
[  368.819714] WARNING: CPU: 11 PID: 2437 at kernel/workqueue.c:3083 __flush_work.isra.0+0x21f/0x230
[  368.819736] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill nls_iso8859_1 nls_cp437 vfat fat ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 snd_hda_codec_realtek ip6t_rpfilter ipt_rpfilter snd_hda_codec_generic ledtrig_audio led_class snd_hda_codec_hdmi xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat snd_hda_intel snd_intel_dspcfg nft_counter intel_rapl_msr snd_intel_sdw_acpi snd_hda_codec edac_mce_amd evdev wmi_bmof mac_hid edac_core intel_rapl_common snd_hda_core crc32_pclmul ghash_clmulni_intel aesni_intel snd_hwdep snd_pcm libaes crypto_simd r8169 cryptd nf_tables rapl realtek snd_timer libcrc32c mdio_devres sp5100_tco watchdog snd sch_fq_codel nfnetlink libphy soundcore k10temp i2c_piix4 video gpio_amdpt gpio_generic pinctrl_amd tiny_power_button wmi acpi_cpufreq button ctr atkbd libps2 serio loop veth bridge stp llc tun
[  368.819797]  vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd ccp rng_core kvm irqbypass fuse deflate efi_pstore pstore configfs efivarfs dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata nvme usbcore crc32c_intel scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  368.819833] CPU: 11 PID: 2437 Comm: python Tainted: G        W  O      5.15.83 #1-NixOS
[  368.819836] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  368.819837] RIP: 0010:__flush_work.isra.0+0x21f/0x230
[  368.819840] Code: 8b 4d 00 4c 8b 45 08 89 ca 48 c1 e9 04 83 e2 08 83 e1 0f 83 ca 02 89 c8 48 0f ba 6d 00 03 e9 13 ff ff ff 0f 0b e9 45 ff ff ff <0f> 0b 45 31 ed e9 3b ff ff ff e8 e2 31 81 00 66 90 0f 1f 44 00 00
[  368.819843] RSP: 0018:ffffb14001d07b28 EFLAGS: 00010246
[  368.819844] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000000
[  368.819846] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff9287271f1318
[  368.819847] RBP: ffff9287271f1318 R08: 0000000000000000 R09: ffffffff96450b50
[  368.819848] R10: 0000000000000000 R11: 0000000000000000 R12: ffff9287271f1318
[  368.819849] R13: 0000000000000001 R14: 0000000000000003 R15: ffff928705e528ac
[  368.819850] FS:  0000000000000000(0000) GS:ffff928a0e4c0000(0000) knlGS:0000000000000000
[  368.819851] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  368.819852] CR2: 00007f4631ed0000 CR3: 0000000106b2e000 CR4: 0000000000750ee0
[  368.819853] PKRU: 55555554
[  368.819854] Call Trace:
[  368.819857]  <TASK>
[  368.819858]  ? __cond_resched+0x31/0x50
[  368.819865]  ? __wait_for_common+0x3b/0x160
[  368.819866]  ? srcu_gp_start_if_needed+0x23b/0x3e0
[  368.819870]  __cancel_work_timer+0x11a/0x1b0
[  368.819873]  kfd_process_notifier_release+0x8b/0x160 [amdgpu]
[  368.820071]  __mmu_notifier_release+0x73/0x210
[  368.820076]  exit_mmap+0x1ad/0x1f0
[  368.820079]  ? delayacct_add_tsk+0x63/0x1b0
[  368.820081]  ? exit_robust_list+0x5c/0x140
[  368.820083]  ? __cond_resched+0x16/0x50
[  368.820084]  ? mutex_lock+0xe/0x30
[  368.820085]  mmput+0x5a/0x140
[  368.820088]  do_exit+0x2f0/0xa40
[  368.820089]  do_group_exit+0x33/0xa0
[  368.820090]  get_signal+0x14a/0x910
[  368.820093]  arch_do_signal_or_restart+0x101/0x730
[  368.820095]  ? do_send_sig_info+0x6b/0xc0
[  368.820096]  ? do_tkill+0x88/0xb0
[  368.820098]  exit_to_user_mode_prepare+0x10e/0x230
[  368.820099]  syscall_exit_to_user_mode+0x18/0x40
[  368.820102]  do_syscall_64+0x48/0x90
[  368.820103]  entry_SYSCALL_64_after_hwframe+0x61/0xcb
[  368.820104] RIP: 0033:0x7f464524500b
[  368.820117] Code: Unable to access opcode bytes at RIP 0x7f4645244fe1.
[  368.820117] RSP: 002b:00007ffe5e59eb00 EFLAGS: 00000246 ORIG_RAX: 000000000000000e
[  368.820118] RAX: 0000000000000000 RBX: 00007f4645201340 RCX: 00007f464524500b
[  368.820119] RDX: 0000000000000000 RSI: 00007ffe5e59eb00 RDI: 0000000000000002
[  368.820119] RBP: 00007ffe5e59ef70 R08: 0000000000000000 R09: 00007ffe5e59eb00
[  368.820119] R10: 0000000000000008 R11: 0000000000000246 R12: 0000000000000001
[  368.820120] R13: 00007ffe5e59ef00 R14: 00007f4631edd000 R15: 00007ffe5e59ef20
[  368.820121]  </TASK>
[  368.820121] ---[ end trace 25d048475f484f4e ]---
[  368.820176] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  368.820176] amdgpu: Resetting wave fronts (cpsch) on dev 00000000a08df1ec
[  390.784230] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  390.784238] amdgpu: Failed to evict process queues
[  390.784239] amdgpu: Failed to evict queues of pasid 0x8003
[  390.784252] ------------[ cut here ]------------
[  390.784254] WARNING: CPU: 2 PID: 2466 at kernel/workqueue.c:3083 __flush_work.isra.0+0x21f/0x230
[  390.784260] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill nls_iso8859_1 nls_cp437 vfat fat ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 snd_hda_codec_realtek ip6t_rpfilter ipt_rpfilter snd_hda_codec_generic ledtrig_audio led_class snd_hda_codec_hdmi xt_pkttype xt_LOG nf_log_syslog xt_tcpudp nft_compat snd_hda_intel snd_intel_dspcfg nft_counter intel_rapl_msr snd_intel_sdw_acpi snd_hda_codec edac_mce_amd evdev wmi_bmof mac_hid edac_core intel_rapl_common snd_hda_core crc32_pclmul ghash_clmulni_intel aesni_intel snd_hwdep snd_pcm libaes crypto_simd r8169 cryptd nf_tables rapl realtek snd_timer libcrc32c mdio_devres sp5100_tco watchdog snd sch_fq_codel nfnetlink libphy soundcore k10temp i2c_piix4 video gpio_amdpt gpio_generic pinctrl_amd tiny_power_button wmi acpi_cpufreq button ctr atkbd libps2 serio loop veth bridge stp llc tun
[  390.784296]  vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd ccp rng_core kvm irqbypass fuse deflate efi_pstore pstore configfs efivarfs dmi_sysfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata nvme usbcore crc32c_intel scsi_mod nvme_core t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  390.784321] CPU: 2 PID: 2466 Comm: python Tainted: G        W  O      5.15.83 #1-NixOS
[  390.784322] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  390.784323] RIP: 0010:__flush_work.isra.0+0x21f/0x230
[  390.784326] Code: 8b 4d 00 4c 8b 45 08 89 ca 48 c1 e9 04 83 e2 08 83 e1 0f 83 ca 02 89 c8 48 0f ba 6d 00 03 e9 13 ff ff ff 0f 0b e9 45 ff ff ff <0f> 0b 45 31 ed e9 3b ff ff ff e8 e2 31 81 00 66 90 0f 1f 44 00 00
[  390.784327] RSP: 0018:ffffb14001e17b28 EFLAGS: 00010246
[  390.784328] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000000
[  390.784329] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff928718bf9318
[  390.784330] RBP: ffff928718bf9318 R08: 0000000000000000 R09: ffffffff96450b50
[  390.784330] R10: 0000000000000000 R11: 0000000000000000 R12: ffff928718bf9318
[  390.784331] R13: 0000000000000001 R14: 0000000000000003 R15: ffff928705e5218c
[  390.784331] FS:  0000000000000000(0000) GS:ffff928a0e280000(0000) knlGS:0000000000000000
[  390.784332] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  390.784333] CR2: 000055620ed12fe4 CR3: 00000001472ac000 CR4: 0000000000750ee0
[  390.784334] PKRU: 55555554
[  390.784335] Call Trace:
[  390.784336]  <TASK>
[  390.784337]  ? __cond_resched+0x31/0x50
[  390.784341]  ? __wait_for_common+0x3b/0x160
[  390.784343]  ? srcu_gp_start_if_needed+0x23b/0x3e0
[  390.784345]  __cancel_work_timer+0x11a/0x1b0
[  390.784347]  kfd_process_notifier_release+0x8b/0x160 [amdgpu]
[  390.784493]  __mmu_notifier_release+0x73/0x210
[  390.784498]  exit_mmap+0x1ad/0x1f0
[  390.784501]  ? delayacct_add_tsk+0x63/0x1b0
[  390.784503]  ? exit_robust_list+0x5c/0x140
[  390.784505]  ? __cond_resched+0x16/0x50
[  390.784506]  ? mutex_lock+0xe/0x30
[  390.784507]  mmput+0x5a/0x140
[  390.784510]  do_exit+0x2f0/0xa40
[  390.784511]  do_group_exit+0x33/0xa0
[  390.784513]  get_signal+0x14a/0x910
[  390.784514]  arch_do_signal_or_restart+0x101/0x730
[  390.784517]  ? do_send_sig_info+0x6b/0xc0
[  390.784518]  ? do_tkill+0x88/0xb0
[  390.784519]  exit_to_user_mode_prepare+0x10e/0x230
[  390.784521]  syscall_exit_to_user_mode+0x18/0x40
[  390.784523]  do_syscall_64+0x48/0x90
[  390.784525]  entry_SYSCALL_64_after_hwframe+0x61/0xcb
[  390.784527] RIP: 0033:0x7fd99a92700b
[  390.784540] Code: Unable to access opcode bytes at RIP 0x7fd99a926fe1.
[  390.784540] RSP: 002b:00007fff8bcc0520 EFLAGS: 00000246 ORIG_RAX: 000000000000000e
[  390.784542] RAX: 0000000000000000 RBX: 00007fd99a8e3340 RCX: 00007fd99a92700b
[  390.784542] RDX: 0000000000000000 RSI: 00007fff8bcc0520 RDI: 0000000000000002
[  390.784543] RBP: 00007fff8bcc0990 R08: 0000000000000000 R09: 00007fff8bcc0520
[  390.784543] R10: 0000000000000008 R11: 0000000000000246 R12: 0000000000000001
[  390.784544] R13: 00007fff8bcc0920 R14: 00007fd935f15000 R15: 00007fff8bcc0940
[  390.784545]  </TASK>
[  390.784545] ---[ end trace 25d048475f484f4f ]---
[  390.784559] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  390.784560] amdgpu: Resetting wave fronts (cpsch) on dev 00000000a08df1ec

```
Edit 1: I am now switching it to staging. It didn't started build screaming (yet).
