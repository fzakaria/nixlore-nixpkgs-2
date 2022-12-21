From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 21 Dec 2022 14:58:59 +0000
Message-ID: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a Ryzen 5600G APU and I am trying to use Tensorflow or PyTorch to do some machine learning stuff. So far whatever one, I am just trying to make it recognize the GPU and make it usable, and so far I was only able to use it on Blender with blender-hip or a [workaround](https://github.com/lucasew/nixcfg/blob/master/nodes/whiterun/rocm-gambiarra.nix) to use it with blender-bin.

### Steps To Reproduce
Steps to reproduce the behavior:

For PyTorch
1. `docker run -it --network=host --device=/dev/kfd --device=/dev/dri --group-add=video --ipc=host --cap-add=SYS_PTRACE --security-opt seccomp=unconfined rocm/pytorch:latest`
2. `python`
3. `import torch`
4. Error: `"hipErrorNoBinaryForGpu: Unable to find code object for all current devices!"
Aborted (core dumped)`

For TensorFlow
1. `docker run -it --network=host --device=/dev/kfd --device=/dev/dri --group-add=video --ipc=host --cap-add=SYS_PTRACE --security-opt seccomp=unconfined rocm/tensorflow:latest`
2. `python`
3. `import tensorflow as tf`
4. `tf.config.list_physical_devices()`
5. Error: `"hipErrorNoBinaryForGpu: Unable to find code object for all current devices!"
Aborted (core dumped)`

If I do an `export HSA_OVERRIDE_GFX_VERSION=10.3.0` and do any activity that actually uses the GPU, like `torch.tensor([[1,2],[3,4]]).to(torch.device('cuda')` it crashes and dmesg shows the following:
```
[  810.761484] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761488] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761492] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761499] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x008012B1
[  810.761500] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: SQC (inst) (0x9)
[  810.761501] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x1
[  810.761502] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761503] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0xb
[  810.761503] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761504] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761507] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761509] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761516] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761516] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761517] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761518] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761518] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761519] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761520] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761521] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] no-retry page fault (src_id:0 ring:221 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761522] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761528] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761529] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761530] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761530] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761531] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761532] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761532] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761536] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761542] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761543] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761543] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761544] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761545] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761545] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761546] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761547] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761549] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761555] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761555] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761556] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761557] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761557] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761558] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761559] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761560] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761561] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761567] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761568] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761568] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761569] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761570] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761570] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761571] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761572] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761573] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761579] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761580] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761581] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761581] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761582] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761582] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761583] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  810.761584] amdgpu 0000:07:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:8 pasid:32772, for process python pid 2536 thread python pid 2536)
[  810.761585] amdgpu 0000:07:00.0: amdgpu:   in page starting at address 0x0000000000000000 from IH client 0x1b (UTCL2)
[  810.761591] amdgpu 0000:07:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00000000
[  810.761592] amdgpu 0000:07:00.0: amdgpu: 	 Faulty UTCL2 client ID: CB (0x0)
[  810.761593] amdgpu 0000:07:00.0: amdgpu: 	 MORE_FAULTS: 0x0
[  810.761593] amdgpu 0000:07:00.0: amdgpu: 	 WALKER_ERROR: 0x0
[  810.761594] amdgpu 0000:07:00.0: amdgpu: 	 PERMISSION_FAULTS: 0x0
[  810.761595] amdgpu 0000:07:00.0: amdgpu: 	 MAPPING_ERROR: 0x0
[  810.761595] amdgpu 0000:07:00.0: amdgpu: 	 RW: 0x0
[  814.761529] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  814.761535] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 6, err_type 2
[  814.761537] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 6, err_type 2
[  814.761538] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 6, err_type 2
[  814.761539] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 6, err_type 2
[  814.761540] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 5, err_type 2
[  814.761541] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 5, err_type 2
[  814.761542] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 5, err_type 2
[  814.761543] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 5, err_type 2
[  814.761544] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 4, err_type 2
[  814.761545] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 4, err_type 2
[  814.761545] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 4, err_type 2
[  814.761546] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 4, err_type 2
[  814.761547] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 3, err_type 2
[  814.761548] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 3, err_type 2
[  814.761549] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 3, err_type 2
[  814.761550] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 3, err_type 2
[  814.761550] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 2, err_type 2
[  814.761551] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 2, err_type 2
[  814.761552] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 2, err_type 2
[  814.761553] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 2, err_type 2
[  814.761554] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 1, err_type 2
[  814.761554] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 1, err_type 2
[  814.761555] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 1, err_type 2
[  814.761556] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 1, err_type 2
[  814.761557] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 1, cu_id 0, err_type 2
[  814.761558] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 2, cu_id 0, err_type 2
[  814.761558] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 3, cu_id 0, err_type 2
[  814.761559] amdgpu: sq_intr: error, se 0, data 0x0, sh 0, priv 1, wave_id 0, simd_id 0, cu_id 0, err_type 2
[  817.502308] ------------[ cut here ]------------
[  817.502313] WARNING: CPU: 11 PID: 2550 at kernel/workqueue.c:3083 __flush_work.isra.0+0x21f/0x230
[  817.502320] Modules linked in: af_packet nf_conntrack_netlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 nft_chain_nat nf_nat rfkill ip6_tables xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 ip6t_rpfilter ipt_rpfilter snd_hda_codec_realtek snd_hda_codec_generic ledtrig_audio led_class xt_pkttype snd_hda_codec_hdmi xt_LOG nf_log_syslog xt_tcpudp nls_iso8859_1 nft_compat nls_cp437 vfat snd_hda_intel fat snd_intel_dspcfg snd_intel_sdw_acpi nft_counter snd_hda_codec intel_rapl_msr wmi_bmof snd_hda_core evdev snd_hwdep r8169 mac_hid snd_pcm realtek snd_timer mdio_devres nf_tables edac_mce_amd snd libphy edac_core soundcore intel_rapl_common libcrc32c crc32_pclmul ghash_clmulni_intel video nfnetlink sp5100_tco aesni_intel watchdog i2c_piix4 k10temp sch_fq_codel libaes deflate crypto_simd cryptd gpio_amdpt efi_pstore gpio_generic wmi pinctrl_amd tiny_power_button acpi_cpufreq rapl button ctr atkbd libps2 serio loop veth
[  817.502356]  bridge stp llc tun vboxnetflt(O) vboxnetadp(O) vboxdrv(O) kvm_amd kvm irqbypass fuse pstore configfs efivarfs ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata usbcore nvme scsi_mod nvme_core crc32c_intel t10_pi crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common usb_common scsi_common rtc_cmos dm_mod amdgpu drm_ttm_helper ttm agpgart iommu_v2 gpu_sched i2c_algo_bit drm_kms_helper syscopyarea sysfillrect sysimgblt fb_sys_fops drm i2c_core backlight
[  817.502381] CPU: 11 PID: 2550 Comm: python Tainted: G        W  O      5.15.82 #1-NixOS
[  817.502383] Hardware name: To Be Filled By O.E.M. To Be Filled By O.E.M./B450M Steel Legend, BIOS P4.00 05/06/2021
[  817.502384] RIP: 0010:__flush_work.isra.0+0x21f/0x230
[  817.502386] Code: 8b 4d 00 4c 8b 45 08 89 ca 48 c1 e9 04 83 e2 08 83 e1 0f 83 ca 02 89 c8 48 0f ba 6d 00 03 e9 13 ff ff ff 0f 0b e9 45 ff ff ff <0f> 0b 45 31 ed e9 3b ff ff ff e8 f2 00 81 00 66 90 0f 1f 44 00 00
[  817.502388] RSP: 0018:ffffab1142487b28 EFLAGS: 00010246
[  817.502389] RAX: 0000000000000000 RBX: 0000000000000000 RCX: 0000000000000000
[  817.502390] RDX: 0000000000000001 RSI: 0000000000000001 RDI: ffff8f0281325318
[  817.502391] RBP: ffff8f0281325318 R08: 0000000000000000 R09: ffffffffbe250a50
[  817.502391] R10: 0000000000000000 R11: 0000000000000000 R12: ffff8f0281325318
[  817.502392] R13: 0000000000000001 R14: 0000000000000003 R15: ffff8f02b8399d8c
[  817.502392] FS:  0000000000000000(0000) GS:ffff8f058e4c0000(0000) knlGS:0000000000000000
[  817.502393] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  817.502394] CR2: 00007ffea315c414 CR3: 0000000148124000 CR4: 0000000000750ee0
[  817.502395] PKRU: 55555554
[  817.502396] Call Trace:
[  817.502398]  <TASK>
[  817.502401]  ? del_timer+0x55/0x80
[  817.502404]  __cancel_work_timer+0x11a/0x1b0
[  817.502406]  kfd_process_notifier_release+0x8b/0x160 [amdgpu]
[  817.502571]  __mmu_notifier_release+0x73/0x210
[  817.502577]  exit_mmap+0x1ad/0x1f0
[  817.502580]  ? delayacct_add_tsk+0x63/0x1b0
[  817.502582]  ? exit_robust_list+0x5c/0x140
[  817.502584]  ? __cond_resched+0x16/0x50
[  817.502586]  ? mutex_lock+0xe/0x30
[  817.502587]  mmput+0x5a/0x140
[  817.502590]  do_exit+0x2f0/0xa40
[  817.502592]  do_group_exit+0x33/0xa0
[  817.502594]  get_signal+0x14a/0x910
[  817.502595]  arch_do_signal_or_restart+0x101/0x730
[  817.502598]  ? do_send_sig_info+0x6b/0xc0
[  817.502600]  ? do_tkill+0x88/0xb0
[  817.502601]  exit_to_user_mode_prepare+0x10e/0x230
[  817.502603]  syscall_exit_to_user_mode+0x18/0x40
[  817.502605]  do_syscall_64+0x48/0x90
[  817.502607]  entry_SYSCALL_64_after_hwframe+0x61/0xcb
[  817.502608] RIP: 0033:0x7f5550f8400b
[  817.502631] Code: Unable to access opcode bytes at RIP 0x7f5550f83fe1.
[  817.502632] RSP: 002b:00007f5335a6eb20 EFLAGS: 00000246 ORIG_RAX: 000000000000000e
[  817.502633] RAX: 0000000000000000 RBX: 00007f5335a6f700 RCX: 00007f5550f8400b
[  817.502634] RDX: 0000000000000000 RSI: 00007f5335a6eb20 RDI: 0000000000000002
[  817.502635] RBP: 00007f5335a6ee30 R08: 0000000000000000 R09: 00007f5335a6eb20
[  817.502635] R10: 0000000000000008 R11: 0000000000000246 R12: 000056099afb14e0
[  817.502636] R13: 0000000000000000 R14: 00007f5335a6edd0 R15: 0000000000000003
[  817.502637]  </TASK>
[  817.502638] ---[ end trace 1cc27b60f1089df3 ]---
[  821.502652] amdgpu: HIQ MQD's queue_doorbell_id0 is not 0, Queue preemption time out
[  821.502654] amdgpu: Resetting wave fronts (cpsch) on dev 000000008c1046c5
```
### Expected behavior
Machine learning working the same as it would work in Google Colab I guess

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Nixcfg revision used to replicate the issue: https://github.com/lucasew/nixcfg/tree/ff430dc0992d9247989f739a326536f87e345d98/nodes/whiterun

A PC with a i5 6400 + RX460 has the same problem but I don't have access to it anymore to test eventual fixes.

### Notify maintainers
@NixOS/rocm-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@whiterun ~ 134$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.11 (Raccoon), 22.11.20221216.9d692a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/flake/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207109
