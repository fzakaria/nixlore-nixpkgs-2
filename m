From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: black screen after resume from suspend
Date: Wed, 29 Mar 2023 04:37:54 +0000
Message-ID: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

i suspended the computer yesterday and resumed today by hitting ENTER. the computer is on, but i only see a black screen, not even a cursor

### Steps To Reproduce
Steps to reproduce the behavior:
1. suspend
2. resume
3. black screen

### Expected behavior
have image on screen

### Screenshots
imagine an all black screenshot

### Additional context
Similar to previous issues:

- https://github.com/NixOS/nixpkgs/issues/170429
- https://github.com/NixOS/nixpkgs/issues/176915
- https://github.com/NixOS/nixpkgs/issues/185212

amdgpu crashed the kernel
```
Mar 29 03:48:43 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=1931602, emitted seq=1931604
Mar 29 03:48:43 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Mar 29 03:48:43 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
Mar 29 03:48:43 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Failed to disallow df cstate
Mar 29 03:48:44 gaming kernel: [drm:dc_dmub_srv_wait_idle [amdgpu]] *ERROR* Error waiting for DMUB idle: status=3
Mar 29 03:48:47 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000036 SMN_C2PMSG_82:0x00000000
Mar 29 03:48:47 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Failed to disable smu features.
Mar 29 03:48:47 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Fail to disable dpm features!
Mar 29 03:48:47 gaming kernel: [drm:amdgpu_device_ip_suspend_phase2 [amdgpu]] *ERROR* suspend of IP block <smu> failed -62
Mar 29 03:48:48 gaming kernel: [drm] psp gfx command DESTROY_TMR(0x7) failed and response status is (0x80000306)
Mar 29 03:48:48 gaming kernel: amdgpu 0000:03:00.0: amdgpu: MODE1 reset
Mar 29 03:48:48 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset
Mar 29 03:48:48 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU smu mode1 reset
Mar 29 03:48:49 gaming systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
Mar 29 03:48:51 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000036 SMN_C2PMSG_82:0x00000000
Mar 29 03:48:51 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset failed
Mar 29 03:48:51 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ASIC reset failed with error, -62 for drm dev, 0000:03:00.0
Mar 29 03:48:58 gaming .gsd-power-wrap[2018]: Error setting property 'PowerSaveMode' on interface org.gnome.Mutter.DisplayConfig: Timeout was reached (g-io-error-quark, 24)
Mar 29 03:49:01 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset succeeded, trying to resume
Mar 29 03:49:01 gaming kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000900000).
Mar 29 03:49:01 gaming kernel: [drm] VRAM is lost due to GPU reset!
Mar 29 03:49:01 gaming kernel: [drm] PSP is resuming...
Mar 29 03:49:02 gaming kernel: [drm] failed to load ucode SMC(0x31) 
Mar 29 03:49:02 gaming kernel: [drm] psp gfx command LOAD_IP_FW(0x6) failed and response status is (0x80000306)
Mar 29 03:49:02 gaming kernel: [drm] reserve 0xa00000 from 0x81fd000000 for PSP TMR
Mar 29 03:49:03 gaming kernel: amdgpu 0000:03:00.0: amdgpu: RAS: optional ras ta ucode is not available
Mar 29 03:49:03 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
Mar 29 03:49:03 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU is resuming...
Mar 29 03:49:03 gaming kernel: amdgpu 0000:03:00.0: amdgpu: smu driver if version = 0x0000000f, smu fw if version = 0x00000013, smu fw program = 0, version = 0x003b2900 (59.41.0)
Mar 29 03:49:03 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU driver if version not matched
Mar 29 03:49:06 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000036 SMN_C2PMSG_82:0x00000000
Mar 29 03:49:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU: I'm not done with your previous command: SMN_C2PMSG_66:0x00000036 SMN_C2PMSG_82:0x00000000
Mar 29 03:49:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Failed to SetDriverDramAddr!
Mar 29 03:49:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Failed to setup smc hw!
Mar 29 03:49:09 gaming kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <smu> failed -62
Mar 29 03:49:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset(1) failed
Mar 29 03:49:09 gaming kernel: [drm] Skip scheduling IBs!
Mar 29 03:49:09 gaming kernel: [drm] Skip scheduling IBs!
Mar 29 03:49:09 gaming kernel: [drm] Skip scheduling IBs!
...
Mar 29 03:49:09 gaming kernel: [drm] Skip scheduling IBs!
Mar 29 03:49:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset end with ret = -62
Mar 29 03:49:09 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* GPU Recovery Failed: -62
Mar 29 03:49:09 gaming kernel: snd_hda_intel 0000:03:00.1: Refused to change power state from D0 to D3hot
Mar 29 03:49:19 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=1931604, emitted seq=1931606
Mar 29 03:49:19 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Mar 29 03:49:19 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
Mar 29 03:49:19 gaming kernel: amdgpu 0000:03:00.0: amdgpu: Failed to disallow df cstate
Mar 29 03:52:24 gaming kernel: INFO: task X:cs0:1456 blocked for more than 122 seconds.
Mar 29 03:52:24 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:52:24 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:52:24 gaming kernel: task:X:cs0           state:D stack:0     pid:1456  ppid:1431   flags:0x00004002
Mar 29 03:52:24 gaming kernel: Call Trace:
Mar 29 03:52:24 gaming kernel:  <TASK>
Mar 29 03:52:24 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:52:24 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:52:24 gaming kernel:  schedule_timeout+0x123/0x160
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_unlock_irqrestore+0x27/0x50
Mar 29 03:52:24 gaming kernel:  ? dma_fence_add_callback+0x6a/0xe0
Mar 29 03:52:24 gaming kernel:  dma_fence_wait_any_timeout+0x204/0x260
Mar 29 03:52:24 gaming kernel:  amdgpu_sa_bo_new+0x464/0x530 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:52:24 gaming kernel:  amdgpu_ib_get+0x43/0x90 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? drm_sched_fence_alloc+0x1e/0x40 [gpu_sched]
Mar 29 03:52:24 gaming kernel:  amdgpu_job_alloc_with_ib+0x72/0xb0 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_vm_sdma_update+0x30b/0x400 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_vm_ptes_update+0x2b0/0x800 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_vm_update_range+0x21e/0x750 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_vm_bo_update+0x2b0/0x570 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_vm_handle_moved+0x10c/0x120 [amdgpu]
Mar 29 03:52:24 gaming kernel:  amdgpu_cs_ioctl+0x130c/0x2090 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? __pfx_amdgpu_cs_ioctl+0x10/0x10 [amdgpu]
Mar 29 03:52:24 gaming kernel:  drm_ioctl_kernel+0xb6/0x140 [drm]
Mar 29 03:52:24 gaming kernel:  drm_ioctl+0x22a/0x3e0 [drm]
Mar 29 03:52:24 gaming kernel:  ? __pfx_amdgpu_cs_ioctl+0x10/0x10 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xbd/0x120
Mar 29 03:52:24 gaming kernel:  amdgpu_drm_ioctl+0x4d/0x80 [amdgpu]
Mar 29 03:52:24 gaming kernel:  __x64_sys_ioctl+0x8b/0xc0
Mar 29 03:52:24 gaming kernel:  do_syscall_64+0x3c/0x90
Mar 29 03:52:24 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x72/0xdc
Mar 29 03:52:24 gaming kernel: RIP: 0033:0x7f9d2b304321
Mar 29 03:52:24 gaming kernel: RSP: 002b:00007f9d217fe7d0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Mar 29 03:52:24 gaming kernel: RAX: ffffffffffffffda RBX: 00007f9d217fe890 RCX: 00007f9d2b304321
Mar 29 03:52:24 gaming kernel: RDX: 00007f9d217fe890 RSI: 00000000c0186444 RDI: 0000000000000013
Mar 29 03:52:24 gaming kernel: RBP: 00000000c0186444 R08: 00007f9d217fe9e0 R09: 00007f9d217fe988
Mar 29 03:52:24 gaming kernel: R10: 0000000000918890 R11: 0000000000000246 R12: 00007f9d217fe9b0
Mar 29 03:52:24 gaming kernel: R13: 0000000000000013 R14: 0000000000000003 R15: 00007f9d217fe988
Mar 29 03:52:24 gaming kernel:  </TASK>
Mar 29 03:52:24 gaming kernel: INFO: task X:3921621 blocked for more than 122 seconds.
Mar 29 03:52:24 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:52:24 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:52:24 gaming kernel: task:X               state:D stack:0     pid:3921621 ppid:1431   flags:0x00000002
Mar 29 03:52:24 gaming kernel: Call Trace:
Mar 29 03:52:24 gaming kernel:  <TASK>
Mar 29 03:52:24 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:52:24 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:52:24 gaming kernel:  schedule_preempt_disabled+0x18/0x30
Mar 29 03:52:24 gaming kernel:  __mutex_lock.constprop.0+0x38d/0x700
Mar 29 03:52:24 gaming kernel:  amdgpu_dm_atomic_commit_tail+0x5f9/0x2c30 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? __sbitmap_get_word+0x24/0x70
Mar 29 03:52:24 gaming kernel:  ? sbitmap_get+0x97/0x1d0
Mar 29 03:52:24 gaming kernel:  ? blk_mq_do_dispatch_sched+0xa1/0x3b0
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_trylock+0x17/0x60
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_unlock+0x19/0x40
Mar 29 03:52:24 gaming kernel:  ? get_page_from_freelist+0x1436/0x1580
Mar 29 03:52:24 gaming kernel:  ? pre_validate_dsc+0x75/0x430 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? drm_atomic_helper_check_planes+0x156/0x230 [drm_kms_helper]
Mar 29 03:52:24 gaming kernel:  ? amdgpu_dm_atomic_check+0x6d3/0x1180 [amdgpu]
Mar 29 03:52:24 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_lock_irq+0x1d/0x50
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_unlock_irq+0x1f/0x40
Mar 29 03:52:24 gaming kernel:  ? __wait_for_common+0x1a7/0x1e0
Mar 29 03:52:24 gaming kernel:  ? __pfx_schedule_timeout+0x10/0x10
Mar 29 03:52:24 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:52:24 gaming kernel:  ? _raw_spin_lock_irqsave+0x28/0x60
Mar 29 03:52:24 gaming kernel:  ? complete_all+0x24/0x90
Mar 29 03:52:24 gaming kernel:  commit_tail+0x91/0x130 [drm_kms_helper]
Mar 29 03:52:24 gaming kernel:  drm_atomic_helper_commit+0x11f/0x150 [drm_kms_helper]
Mar 29 03:52:24 gaming kernel:  drm_atomic_commit+0x97/0xd0 [drm]
Mar 29 03:52:24 gaming kernel:  ? __pfx___drm_printfn_info+0x10/0x10 [drm]
Mar 29 03:52:24 gaming kernel:  drm_mode_gamma_set_ioctl+0x399/0x530 [drm]
Mar 29 03:52:24 gaming kernel:  ? __pfx_drm_mode_gamma_set_ioctl+0x10/0x10 [drm]
Mar 29 03:52:24 gaming kernel:  drm_ioctl_kernel+0xb6/0x140 [drm]
Mar 29 03:52:24 gaming kernel:  drm_ioctl+0x22a/0x3e0 [drm]
Mar 29 03:52:24 gaming kernel:  ? __pfx_drm_mode_gamma_set_ioctl+0x10/0x10 [drm]
Mar 29 03:52:24 gaming kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xbd/0x120
Mar 29 03:52:24 gaming kernel:  amdgpu_drm_ioctl+0x4d/0x80 [amdgpu]
Mar 29 03:52:24 gaming kernel:  __x64_sys_ioctl+0x8b/0xc0
Mar 29 03:52:24 gaming kernel:  do_syscall_64+0x3c/0x90
Mar 29 03:52:24 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x72/0xdc
Mar 29 03:52:24 gaming kernel: RIP: 0033:0x7fcd3a504321
Mar 29 03:52:24 gaming kernel: RSP: 002b:00007fffec233be0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Mar 29 03:52:24 gaming kernel: RAX: ffffffffffffffda RBX: 00007fffec233c70 RCX: 00007fcd3a504321
Mar 29 03:52:24 gaming kernel: RDX: 00007fffec233c70 RSI: 00000000c02064a5 RDI: 0000000000000010
Mar 29 03:52:24 gaming kernel: RBP: 00000000c02064a5 R08: 00000000019d31f0 R09: 00000000019d33f0
Mar 29 03:52:24 gaming kernel: R10: 0000000000000042 R11: 0000000000000246 R12: 00000000019d2b30
Mar 29 03:52:24 gaming kernel: R13: 0000000000000010 R14: 00000000019ce570 R15: 0000000000000000
Mar 29 03:52:24 gaming kernel:  </TASK>
Mar 29 03:52:24 gaming kernel: INFO: task kworker/u32:26:3921699 blocked for more than 122 seconds.
Mar 29 03:52:24 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:52:24 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:52:24 gaming kernel: task:kworker/u32:26  state:D stack:0     pid:3921699 ppid:2      flags:0x00004000
Mar 29 03:52:24 gaming kernel: Workqueue: amdgpu-reset-dev drm_sched_job_timedout [gpu_sched]
Mar 29 03:52:24 gaming kernel: Call Trace:
Mar 29 03:52:24 gaming kernel:  <TASK>
Mar 29 03:52:24 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:52:24 gaming kernel:  ? __wake_up_klogd.part.0+0x56/0x80
Mar 29 03:52:24 gaming kernel:  ? dev_vprintk_emit+0x175/0x19d
Mar 29 03:52:24 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:52:24 gaming kernel:  schedule_preempt_disabled+0x18/0x30
Mar 29 03:52:24 gaming kernel:  __mutex_lock.constprop.0+0x38d/0x700
Mar 29 03:52:24 gaming kernel:  dm_suspend+0xcc/0x1e0 [amdgpu]
Mar 29 03:52:25 gaming kernel:  amdgpu_device_ip_suspend_phase1+0x72/0xe0 [amdgpu]
Mar 29 03:52:25 gaming kernel:  amdgpu_device_ip_suspend+0x20/0x70 [amdgpu]
Mar 29 03:52:25 gaming kernel:  amdgpu_device_pre_asic_reset+0xd5/0x290 [amdgpu]
Mar 29 03:52:25 gaming kernel:  amdgpu_device_gpu_recover.cold+0x5f8/0xb4a [amdgpu]
Mar 29 03:52:25 gaming kernel:  amdgpu_job_timedout+0x18a/0x1c0 [amdgpu]
Mar 29 03:52:25 gaming kernel:  ? _raw_spin_unlock+0x19/0x40
Mar 29 03:52:25 gaming kernel:  drm_sched_job_timedout+0x77/0x110 [gpu_sched]
Mar 29 03:52:25 gaming kernel:  process_one_work+0x1e2/0x3b0
Mar 29 03:52:25 gaming kernel:  worker_thread+0x54/0x3a0
Mar 29 03:52:25 gaming kernel:  ? __pfx_worker_thread+0x10/0x10
Mar 29 03:52:25 gaming kernel:  kthread+0xe9/0x110
Mar 29 03:52:25 gaming kernel:  ? __pfx_kthread+0x10/0x10
Mar 29 03:52:25 gaming kernel:  ret_from_fork+0x29/0x50
Mar 29 03:52:25 gaming kernel:  </TASK>
Mar 29 03:54:27 gaming kernel: INFO: task X:cs0:1456 blocked for more than 245 seconds.
Mar 29 03:54:27 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:54:27 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:54:27 gaming kernel: task:X:cs0           state:D stack:0     pid:1456  ppid:1431   flags:0x00004002
Mar 29 03:54:27 gaming kernel: Call Trace:
Mar 29 03:54:27 gaming kernel:  <TASK>
Mar 29 03:54:27 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:54:27 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:54:27 gaming kernel:  schedule_timeout+0x123/0x160
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_unlock_irqrestore+0x27/0x50
Mar 29 03:54:27 gaming kernel:  ? dma_fence_add_callback+0x6a/0xe0
Mar 29 03:54:27 gaming kernel:  dma_fence_wait_any_timeout+0x204/0x260
Mar 29 03:54:27 gaming kernel:  amdgpu_sa_bo_new+0x464/0x530 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:54:27 gaming kernel:  amdgpu_ib_get+0x43/0x90 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? drm_sched_fence_alloc+0x1e/0x40 [gpu_sched]
Mar 29 03:54:27 gaming kernel:  amdgpu_job_alloc_with_ib+0x72/0xb0 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_vm_sdma_update+0x30b/0x400 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_vm_ptes_update+0x2b0/0x800 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_vm_update_range+0x21e/0x750 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_vm_bo_update+0x2b0/0x570 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_vm_handle_moved+0x10c/0x120 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_cs_ioctl+0x130c/0x2090 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? __pfx_amdgpu_cs_ioctl+0x10/0x10 [amdgpu]
Mar 29 03:54:27 gaming kernel:  drm_ioctl_kernel+0xb6/0x140 [drm]
Mar 29 03:54:27 gaming kernel:  drm_ioctl+0x22a/0x3e0 [drm]
Mar 29 03:54:27 gaming kernel:  ? __pfx_amdgpu_cs_ioctl+0x10/0x10 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xbd/0x120
Mar 29 03:54:27 gaming kernel:  amdgpu_drm_ioctl+0x4d/0x80 [amdgpu]
Mar 29 03:54:27 gaming kernel:  __x64_sys_ioctl+0x8b/0xc0
Mar 29 03:54:27 gaming kernel:  do_syscall_64+0x3c/0x90
Mar 29 03:54:27 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x72/0xdc
Mar 29 03:54:27 gaming kernel: RIP: 0033:0x7f9d2b304321
Mar 29 03:54:27 gaming kernel: RSP: 002b:00007f9d217fe7d0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Mar 29 03:54:27 gaming kernel: RAX: ffffffffffffffda RBX: 00007f9d217fe890 RCX: 00007f9d2b304321
Mar 29 03:54:27 gaming kernel: RDX: 00007f9d217fe890 RSI: 00000000c0186444 RDI: 0000000000000013
Mar 29 03:54:27 gaming kernel: RBP: 00000000c0186444 R08: 00007f9d217fe9e0 R09: 00007f9d217fe988
Mar 29 03:54:27 gaming kernel: R10: 0000000000918890 R11: 0000000000000246 R12: 00007f9d217fe9b0
Mar 29 03:54:27 gaming kernel: R13: 0000000000000013 R14: 0000000000000003 R15: 00007f9d217fe988
Mar 29 03:54:27 gaming kernel:  </TASK>
Mar 29 03:54:27 gaming kernel: INFO: task X:3921621 blocked for more than 245 seconds.
Mar 29 03:54:27 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:54:27 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:54:27 gaming kernel: task:X               state:D stack:0     pid:3921621 ppid:1431   flags:0x00000002
Mar 29 03:54:27 gaming kernel: Call Trace:
Mar 29 03:54:27 gaming kernel:  <TASK>
Mar 29 03:54:27 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:54:27 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:54:27 gaming kernel:  schedule_preempt_disabled+0x18/0x30
Mar 29 03:54:27 gaming kernel:  __mutex_lock.constprop.0+0x38d/0x700
Mar 29 03:54:27 gaming kernel:  amdgpu_dm_atomic_commit_tail+0x5f9/0x2c30 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? __sbitmap_get_word+0x24/0x70
Mar 29 03:54:27 gaming kernel:  ? sbitmap_get+0x97/0x1d0
Mar 29 03:54:27 gaming kernel:  ? blk_mq_do_dispatch_sched+0xa1/0x3b0
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_trylock+0x17/0x60
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_unlock+0x19/0x40
Mar 29 03:54:27 gaming kernel:  ? get_page_from_freelist+0x1436/0x1580
Mar 29 03:54:27 gaming kernel:  ? pre_validate_dsc+0x75/0x430 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? drm_atomic_helper_check_planes+0x156/0x230 [drm_kms_helper]
Mar 29 03:54:27 gaming kernel:  ? amdgpu_dm_atomic_check+0x6d3/0x1180 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_lock_irq+0x1d/0x50
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_unlock_irq+0x1f/0x40
Mar 29 03:54:27 gaming kernel:  ? __wait_for_common+0x1a7/0x1e0
Mar 29 03:54:27 gaming kernel:  ? __pfx_schedule_timeout+0x10/0x10
Mar 29 03:54:27 gaming kernel:  ? preempt_count_add+0x74/0xa0
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_lock_irqsave+0x28/0x60
Mar 29 03:54:27 gaming kernel:  ? complete_all+0x24/0x90
Mar 29 03:54:27 gaming kernel:  commit_tail+0x91/0x130 [drm_kms_helper]
Mar 29 03:54:27 gaming kernel:  drm_atomic_helper_commit+0x11f/0x150 [drm_kms_helper]
Mar 29 03:54:27 gaming kernel:  drm_atomic_commit+0x97/0xd0 [drm]
Mar 29 03:54:27 gaming kernel:  ? __pfx___drm_printfn_info+0x10/0x10 [drm]
Mar 29 03:54:27 gaming kernel:  drm_mode_gamma_set_ioctl+0x399/0x530 [drm]
Mar 29 03:54:27 gaming kernel:  ? __pfx_drm_mode_gamma_set_ioctl+0x10/0x10 [drm]
Mar 29 03:54:27 gaming kernel:  drm_ioctl_kernel+0xb6/0x140 [drm]
Mar 29 03:54:27 gaming kernel:  drm_ioctl+0x22a/0x3e0 [drm]
Mar 29 03:54:27 gaming kernel:  ? __pfx_drm_mode_gamma_set_ioctl+0x10/0x10 [drm]
Mar 29 03:54:27 gaming kernel:  ? ioctl_has_perm.constprop.0.isra.0+0xbd/0x120
Mar 29 03:54:27 gaming kernel:  amdgpu_drm_ioctl+0x4d/0x80 [amdgpu]
Mar 29 03:54:27 gaming kernel:  __x64_sys_ioctl+0x8b/0xc0
Mar 29 03:54:27 gaming kernel:  do_syscall_64+0x3c/0x90
Mar 29 03:54:27 gaming kernel:  entry_SYSCALL_64_after_hwframe+0x72/0xdc
Mar 29 03:54:27 gaming kernel: RIP: 0033:0x7fcd3a504321
Mar 29 03:54:27 gaming kernel: RSP: 002b:00007fffec233be0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Mar 29 03:54:27 gaming kernel: RAX: ffffffffffffffda RBX: 00007fffec233c70 RCX: 00007fcd3a504321
Mar 29 03:54:27 gaming kernel: RDX: 00007fffec233c70 RSI: 00000000c02064a5 RDI: 0000000000000010
Mar 29 03:54:27 gaming kernel: RBP: 00000000c02064a5 R08: 00000000019d31f0 R09: 00000000019d33f0
Mar 29 03:54:27 gaming kernel: R10: 0000000000000042 R11: 0000000000000246 R12: 00000000019d2b30
Mar 29 03:54:27 gaming kernel: R13: 0000000000000010 R14: 00000000019ce570 R15: 0000000000000000
Mar 29 03:54:27 gaming kernel:  </TASK>
Mar 29 03:54:27 gaming kernel: INFO: task kworker/u32:26:3921699 blocked for more than 245 seconds.
Mar 29 03:54:27 gaming kernel:       Not tainted 6.2.0 #1-NixOS
Mar 29 03:54:27 gaming kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Mar 29 03:54:27 gaming kernel: task:kworker/u32:26  state:D stack:0     pid:3921699 ppid:2      flags:0x00004000
Mar 29 03:54:27 gaming kernel: Workqueue: amdgpu-reset-dev drm_sched_job_timedout [gpu_sched]
Mar 29 03:54:27 gaming kernel: Call Trace:
Mar 29 03:54:27 gaming kernel:  <TASK>
Mar 29 03:54:27 gaming kernel:  __schedule+0x30d/0x1270
Mar 29 03:54:27 gaming kernel:  ? __wake_up_klogd.part.0+0x56/0x80
Mar 29 03:54:27 gaming kernel:  ? dev_vprintk_emit+0x175/0x19d
Mar 29 03:54:27 gaming kernel:  schedule+0x61/0xe0
Mar 29 03:54:27 gaming kernel:  schedule_preempt_disabled+0x18/0x30
Mar 29 03:54:27 gaming kernel:  __mutex_lock.constprop.0+0x38d/0x700
Mar 29 03:54:27 gaming kernel:  dm_suspend+0xcc/0x1e0 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_device_ip_suspend_phase1+0x72/0xe0 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_device_ip_suspend+0x20/0x70 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_device_pre_asic_reset+0xd5/0x290 [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_device_gpu_recover.cold+0x5f8/0xb4a [amdgpu]
Mar 29 03:54:27 gaming kernel:  amdgpu_job_timedout+0x18a/0x1c0 [amdgpu]
Mar 29 03:54:27 gaming kernel:  ? _raw_spin_unlock+0x19/0x40
Mar 29 03:54:27 gaming kernel:  drm_sched_job_timedout+0x77/0x110 [gpu_sched]
Mar 29 03:54:27 gaming kernel:  process_one_work+0x1e2/0x3b0
Mar 29 03:54:27 gaming kernel:  worker_thread+0x54/0x3a0
Mar 29 03:54:27 gaming kernel:  ? __pfx_worker_thread+0x10/0x10
Mar 29 03:54:27 gaming kernel:  kthread+0xe9/0x110
Mar 29 03:54:27 gaming kernel:  ? __pfx_kthread+0x10/0x10
Mar 29 03:54:27 gaming kernel:  ret_from_fork+0x29/0x50
Mar 29 03:54:27 gaming kernel:  </TASK>
```
full system log: [amdgpu_crash.txt.zip](https://github.com/NixOS/nixpkgs/files/11096594/amdgpu_crash.txt.zip)

probably something upstream (amdgpu) has to fix

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6, NixOS, 22.11 (Raccoon), 22.11.3196.cd34d6ed7ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223690
