From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop glitched out after login (amdgpu)
Date: Fri, 05 Aug 2022 09:01:09 +0000
Message-ID: <185212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185212
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I resumed the system and logged in. Instead of the desktop, i get a flickering, glitched out screen.

![signal-2022-08-05-102559](https://user-images.githubusercontent.com/91113/183038073-24bbb6d7-208f-45a6-8075-d934f5c867e1.jpeg)

https://user-images.githubusercontent.com/91113/183038233-d89ba0f7-60ed-4629-a916-6c47206bc4e9.mp4

(it flickers when i click the second, left monitor, but not on the right)

i switched to tty1 (don't get a prompt) and switch back to tty7 (desktop):

https://user-images.githubusercontent.com/91113/183038242-a59bb5cc-1540-4511-af62-1d2b8d086440.mp4

60 Hz flickering. This could probably hurt people with epilepsy!

System Journal:
```
Aug 05 10:11:57 gaming systemd[320548]: pam_unix(systemd-user:session): session closed for user lightdm
Aug 05 10:11:57 gaming systemd[1]: user@78.service: Deactivated successfully.
Aug 05 10:11:57 gaming systemd[1]: Stopped User Manager for UID 78.
Aug 05 10:11:57 gaming systemd[1]: user@78.service: Consumed 576ms CPU time, read 2.4M from disk, written 16.0K to disk, no IP traffic.
Aug 05 10:11:57 gaming systemd[1]: Stopping User Runtime Directory /run/user/78...
Aug 05 10:11:57 gaming xsession[8492]: gnome-session-binary[8492]: DEBUG(+): GsmSystemd: received logind signal: UserRemoved
Aug 05 10:11:57 gaming xsession[8492]: gnome-session-binary[8492]: DEBUG(+): GsmSystemd: ignoring UserRemoved signal
Aug 05 10:11:57 gaming gnome-session-binary[8492]: DEBUG(+): GsmSystemd: received logind signal: UserRemoved
Aug 05 10:11:57 gaming gnome-session-binary[8492]: DEBUG(+): GsmSystemd: ignoring UserRemoved signal
Aug 05 10:11:57 gaming systemd[1]: run-user-78.mount: Deactivated successfully.
Aug 05 10:11:57 gaming systemd[1]: user-runtime-dir@78.service: Deactivated successfully.
Aug 05 10:11:57 gaming systemd[1]: Stopped User Runtime Directory /run/user/78.
Aug 05 10:11:57 gaming systemd[1]: systemd-hostnamed.service: Deactivated successfully.
Aug 05 10:11:59 gaming kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
Aug 05 10:11:59 gaming kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
Aug 05 10:11:59 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, but soft recovered
...
Aug 05 10:12:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: IH ring buffer overflow (0x000A64C0, 0x00024220, 0x000264E0)
Aug 05 10:12:09 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx_0.0.0 timeout, signaled seq=51691341, emitted seq=51691344
Aug 05 10:12:09 gaming kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process .gala-wrapped pid 141456 thread gala:cs0 pid 141463
Aug 05 10:12:09 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset begin!
Aug 05 10:12:10 gaming kernel: amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
Aug 05 10:12:10 gaming kernel: [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KGQ disable failed
Aug 05 10:12:10 gaming kernel: amdgpu 0000:03:00.0: [drm:amdgpu_ring_test_helper [amdgpu]] *ERROR* ring kiq_2.1.0 test failed (-110)
Aug 05 10:12:10 gaming kernel: [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* KCQ disable failed
Aug 05 10:12:10 gaming kernel: [drm:gfx_v10_0_hw_fini [amdgpu]] *ERROR* failed to halt cp gfx
Aug 05 10:12:10 gaming kernel: [drm] free PSP TMR buffer
Aug 05 10:12:10 gaming kernel: CPU: 12 PID: 320397 Comm: kworker/u32:54 Not tainted 5.18.15 #1-NixOS
Aug 05 10:12:10 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F10 11/05/2021
Aug 05 10:12:10 gaming kernel: Workqueue: amdgpu-reset-dev drm_sched_job_timedout [gpu_sched]
Aug 05 10:12:10 gaming kernel: Call Trace:
Aug 05 10:12:10 gaming kernel:  <TASK>
Aug 05 10:12:10 gaming kernel:  dump_stack_lvl+0x45/0x5e
Aug 05 10:12:10 gaming kernel:  amdgpu_do_asic_reset+0x28/0x44e [amdgpu]
Aug 05 10:12:10 gaming kernel:  amdgpu_device_gpu_recover_imp.cold+0x613/0x8e7 [amdgpu]
Aug 05 10:12:10 gaming kernel:  amdgpu_job_timedout+0x153/0x190 [amdgpu]
Aug 05 10:12:10 gaming kernel:  drm_sched_job_timedout+0x73/0x110 [gpu_sched]
Aug 05 10:12:10 gaming kernel:  process_one_work+0x1e2/0x3b0
Aug 05 10:12:10 gaming kernel:  worker_thread+0x50/0x3a0
Aug 05 10:12:10 gaming kernel:  ? rescuer_thread+0x390/0x390
Aug 05 10:12:10 gaming kernel:  kthread+0xe5/0x110
Aug 05 10:12:10 gaming kernel:  ? kthread_complete_and_exit+0x20/0x20
Aug 05 10:12:10 gaming kernel:  ret_from_fork+0x1f/0x30
Aug 05 10:12:10 gaming kernel:  </TASK>
Aug 05 10:12:10 gaming kernel: amdgpu 0000:03:00.0: amdgpu: MODE1 reset
Aug 05 10:12:10 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU mode1 reset
Aug 05 10:12:10 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU smu mode1 reset
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset succeeded, trying to resume
Aug 05 10:12:11 gaming kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000900000).
Aug 05 10:12:11 gaming kernel: [drm] VRAM is lost due to GPU reset!
Aug 05 10:12:11 gaming kernel: [drm] PSP is resuming...
Aug 05 10:12:11 gaming kernel: [drm] reserve 0xa00000 from 0x819a800000 for PSP TMR
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: RAS: optional ras ta ucode is not available
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU is resuming...
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: smu driver if version = 0x0000000f, smu fw if version = 0x00000013, smu fw program = 0, version = 0x003b2800 (59.40.0)
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU driver if version not matched
Aug 05 10:12:11 gaming kernel: amdgpu 0000:03:00.0: amdgpu: SMU is resumed successfully!
Aug 05 10:12:11 gaming kernel: [drm] DMUB hardware initialized: version=0x0202000C
Aug 05 10:12:12 gaming kernel: [drm] kiq ring mec 2 pipe 1 q 0
Aug 05 10:12:12 gaming kernel: [drm] VCN decode and encode initialized successfully(under DPG Mode).
Aug 05 10:12:12 gaming kernel: [drm] JPEG decode initialized successfully.
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring gfx_0.0.0 uses VM inv eng 0 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring sdma0 uses VM inv eng 12 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring sdma1 uses VM inv eng 13 on hub 0
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring vcn_dec_0 uses VM inv eng 0 on hub 1
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring vcn_enc_0.0 uses VM inv eng 1 on hub 1
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring vcn_enc_0.1 uses VM inv eng 4 on hub 1
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: ring jpeg_dec uses VM inv eng 5 on hub 1
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: recover vram bo from shadow start
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: recover vram bo from shadow done
Aug 05 10:12:12 gaming kernel: [drm] Skip scheduling IBs!
Aug 05 10:12:12 gaming kernel: [drm] Skip scheduling IBs!
Aug 05 10:12:12 gaming kernel: amdgpu 0000:03:00.0: amdgpu: GPU reset(6) succeeded!
...
Aug 05 10:18:55 gaming gala.desktop[141456]: amdgpu: The CS has been cancelled because the context is lost.
...
Aug 05 10:22:33 gaming gnome-session-binary[8492]: DEBUG(+): System inhibitor fd is 19
Aug 05 10:22:34 gaming kernel: amdgpu_cs_ioctl: 471 callbacks suppressed
Aug 05 10:22:34 gaming kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
...
Aug 05 10:22:34 gaming kernel: [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
Aug 05 10:22:39 gaming kernel: amdgpu_cs_ioctl: 535 callbacks suppressed
```
Full log after resume:
[journal.txt](https://github.com/NixOS/nixpkgs/files/9267093/journal.txt)

### Steps To Reproduce
Steps to reproduce the behavior:
1. have too many tabs in chrome
2. suspend the system
3. resume and login
4. GLITCH

### Expected behavior

A stable system.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

In other, similar situations, i get this screen from Pantheon desktop.

![signal-2022-08-05-104317_002](https://user-images.githubusercontent.com/91113/183039181-9eb0e2f2-2e09-4cc1-96a6-0e130988cd2a.jpeg)

I use mainline Kernel. I think the LTS kernel worked more stable.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.15, NixOS, 22.05 (Quokka), 22.05.2134.e43cf174846`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Hardware

- Intel i9-9900K processor with 3.6GHz
- G.Skill Ripjaws 32 GB DDR4 RAM (3200 MHz)
- Samsung 970 EVO Plus 1TB NVMe M.2 SSD
- AMD Radeon RX 6600 XT graphics card with 8 GB VRAM
- Gigabyte Z390 UD motherboard

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185212
