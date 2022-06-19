From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: suddenly no image output
Date: Sun, 19 Jun 2022 14:32:09 +0000
Message-ID: <176915.c1159742030@nixpkgs.nixlore.dev>
In-Reply-To: <176915@nixpkgs.nixlore.dev>
References: <176915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176915#issuecomment-1159742030
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem with an old amd gpu. After playing a game for a while my screen freezes. I'm not sure if it is related
GPU: Radeon HD 7970/8970 OEM / R9 280X
logs
```
Jun 19 15:03:35 desktop kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx timeout, signaled seq=241742, emitted seq=241745
Jun 19 15:03:35 desktop kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process VRising.exe pid 1896 thread dxvk-submit pid 1958
Jun 19 15:03:35 desktop kernel: amdgpu 0000:06:00.0: amdgpu: GPU recovery disabled.
Jun 19 15:03:35 desktop kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=43529, emitted seq=43531
Jun 19 15:03:35 desktop kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
Jun 19 15:03:35 desktop kernel: amdgpu 0000:06:00.0: amdgpu: GPU recovery disabled.
Jun 19 15:03:50 desktop kernel: show_signal_msg: 122 callbacks suppressed
Jun 19 15:03:50 desktop kernel: GpuWatchdog[1460]: segfault at 0 ip 00007f42ffac731f sp 00007f42e72d03a0 error 6 in libcef.so[7f42fb88c000+6f5e000]
Jun 19 15:03:50 desktop kernel: Code: 89 de e8 74 30 8e fe 80 7d cf 00 79 09 48 8b 7d b8 e8 e5 d5 d1 02 41 8b 84 24 e0 00 00 00 89 45 b8 48 8d 7d b8 e8 e1 51 dc fb <c7> 04 25 00 00 00 00 37 13 00 00 48 83 c4 38 5b 41 5c 41 5d 41 5e
Jun 19 15:07:08 desktop kernel: INFO: task GpuWatchdog:1460 blocked for more than 122 seconds.
Jun 19 15:07:08 desktop kernel:       Not tainted 5.15.47 #1-NixOS
Jun 19 15:07:08 desktop kernel: "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
Jun 19 15:07:08 desktop kernel: task:GpuWatchdog     state:D stack:    0 pid: 1460 ppid:  1413 flags:0x00004002
Jun 19 15:07:08 desktop kernel: Call Trace:
Jun 19 15:07:08 desktop kernel:  <TASK>
Jun 19 15:07:08 desktop kernel:  __schedule+0x2e1/0x1420
Jun 19 15:07:08 desktop kernel:  ? amdgpu_sync_peek_fence+0x11b/0x160 [amdgpu]
Jun 19 15:07:08 desktop kernel:  ? kmem_cache_free+0x22a/0x2a0
Jun 19 15:07:08 desktop kernel:  schedule+0x44/0xa0
Jun 19 15:07:08 desktop kernel:  schedule_timeout+0xfc/0x140
Jun 19 15:07:08 desktop kernel:  ? amdgpu_sync_get_fence+0x63/0xf0 [amdgpu]
Jun 19 15:07:08 desktop kernel:  ? kmem_cache_free+0x22a/0x2a0
Jun 19 15:07:08 desktop kernel:  dma_fence_default_wait+0x1a4/0x240
Jun 19 15:07:08 desktop kernel:  ? dma_fence_free+0x20/0x20
Jun 19 15:07:08 desktop kernel:  dma_fence_wait_timeout+0xae/0xd0
Jun 19 15:07:08 desktop kernel:  drm_sched_entity_fini+0xcd/0x230 [gpu_sched]
Jun 19 15:07:08 desktop kernel:  amdgpu_ctx_mgr_entity_fini+0x91/0xd0 [amdgpu]
Jun 19 15:07:08 desktop kernel:  amdgpu_ctx_mgr_fini+0x2e/0xc0 [amdgpu]
Jun 19 15:07:08 desktop kernel:  amdgpu_driver_postclose_kms+0x163/0x240 [amdgpu]
Jun 19 15:07:08 desktop kernel:  drm_file_free.part.0+0x246/0x2f0 [drm]
Jun 19 15:07:08 desktop kernel:  drm_release+0x65/0xd0 [drm]
Jun 19 15:07:08 desktop kernel:  __fput+0x8c/0x240
Jun 19 15:07:08 desktop kernel:  task_work_run+0x65/0xa0
Jun 19 15:07:08 desktop kernel:  do_exit+0x348/0xa50
Jun 19 15:07:08 desktop kernel:  do_group_exit+0x33/0xa0
Jun 19 15:07:08 desktop kernel:  get_signal+0x14a/0x910
Jun 19 15:07:08 desktop kernel:  ? send_signal+0x3f/0x120
Jun 19 15:07:08 desktop kernel:  arch_do_signal_or_restart+0xfd/0x730
Jun 19 15:07:08 desktop kernel:  ? force_sig_fault+0x4e/0x70
Jun 19 15:07:08 desktop kernel:  ? __bad_area_nosemaphore+0x11c/0x190
Jun 19 15:07:08 desktop kernel:  exit_to_user_mode_prepare+0xf6/0x150
Jun 19 15:07:08 desktop kernel:  ? asm_exc_page_fault+0x8/0x30
Jun 19 15:07:08 desktop kernel:  irqentry_exit_to_user_mode+0x5/0x10
Jun 19 15:07:08 desktop kernel:  asm_exc_page_fault+0x1e/0x30
Jun 19 15:07:08 desktop kernel: RIP: 0033:0x7f42ffac731f
Jun 19 15:07:08 desktop kernel: RSP: 002b:00007f42e72d03a0 EFLAGS: 00010202
Jun 19 15:07:08 desktop kernel: RAX: 000000000007a773 RBX: 0000000000000001 RCX: 00007f4302df91c0
Jun 19 15:07:08 desktop kernel: RDX: 0000000000000036 RSI: 00007f4302df9270 RDI: 00007f42e72d03b8
Jun 19 15:07:08 desktop kernel: RBP: 00007f42e72d0400 R08: 0000000000000008 R09: 00007f42f96feec0
Jun 19 15:07:08 desktop kernel: R10: 00007f42f971e980 R11: 00007f42f9749bb0 R12: 0000236ed296a700
Jun 19 15:07:08 desktop kernel: R13: 00007f4302df9270 R14: 00007f42e72d03b8 R15: 0000000000000001
Jun 19 15:07:08 desktop kernel:  </TASK>
```
