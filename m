From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops in i915 when opening libreoffice
Date: Fri, 20 Aug 2021 14:42:19 +0000
Message-ID: <134934.c902741620@nixpkgs.nixlore.dev>
In-Reply-To: <134934@nixpkgs.nixlore.dev>
References: <134934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134934#issuecomment-902741620
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing a similar crash on a Lenovo Thinkpad P52 during boot (using bumblebee: i915 and nvidia).
Works fine on 5.10.45 and 5.13.11, but crashes reliably on 5.10.57.

I have no problem using the latest kernel.

```
Aug 20 16:03:59 XT42 kernel: BUG: kernel NULL pointer dereference, address: 0000000000000160
Aug 20 16:03:59 XT42 kernel: #PF: supervisor read access in kernel mode
Aug 20 16:03:59 XT42 kernel: #PF: error_code(0x0000) - not-present page
Aug 20 16:03:59 XT42 kernel: PGD 800000011ca68067 P4D 800000011ca68067 PUD 11cb19067 PMD 0
Aug 20 16:03:59 XT42 kernel: Oops: 0000 [#1] SMP PTI
Aug 20 16:03:59 XT42 kernel: CPU: 6 PID: 1650 Comm: X Tainted: G           O      5.10.57 #1-NixOS
Aug 20 16:03:59 XT42 kernel: Hardware name: LENOVO 20M9S0K400/20M9S0K400, BIOS N2CET48W (1.31 ) 11/04/2019
Aug 20 16:03:59 XT42 kernel: RIP: 0010:eb_parse+0x293/0x420 [i915]
Aug 20 16:03:59 XT42 kernel: Code: ff 8b 43 58 8d 50 01 48 8d 04 80 48 c1 e0 04 48 03 43 20 89 53 58 48 89 43 48 c7 40 08 00 00 00 80 b8 01 00 00 00 48 8b >
Aug 20 16:03:59 XT42 kernel: RSP: 0018:ffffabf180f73a38 EFLAGS: 00010282
Aug 20 16:03:59 XT42 kernel: RAX: 0000000000000001 RBX: ffff9ee99c955220 RCX: 0000000000006938
Aug 20 16:03:59 XT42 kernel: RDX: 0000000000000005 RSI: ffff9ee9a9398200 RDI: ffff9ee9ab441b00
Aug 20 16:03:59 XT42 kernel: RBP: 00000000000000a8 R08: 0000000000001000 R09: ffff9ee9a359b000
Aug 20 16:03:59 XT42 kernel: R10: ffffabf1808b3000 R11: 000000000000000a R12: ffff9ee99c9551d0
Aug 20 16:03:59 XT42 kernel: R13: ffff9ee9a9398400 R14: ffff9ee9a939ca00 R15: 0000000000000000
Aug 20 16:03:59 XT42 kernel: FS:  00007ff2703cf980(0000) GS:ffff9ef0fd780000(0000) knlGS:0000000000000000
Aug 20 16:03:59 XT42 kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Aug 20 16:03:59 XT42 kernel: CR2: 0000000000000160 CR3: 00000001211e0002 CR4: 00000000003706e0
Aug 20 16:03:59 XT42 kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Aug 20 16:03:59 XT42 kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Aug 20 16:03:59 XT42 kernel: Call Trace:
Aug 20 16:03:59 XT42 kernel:  eb_relocate_parse_slow+0x3e4/0x5f0 [i915]
Aug 20 16:03:59 XT42 kernel:  ? eb_validate_vmas+0x300/0x5f0 [i915]
Aug 20 16:03:59 XT42 kernel:  i915_gem_do_execbuffer+0x1122/0x1e30 [i915]
Aug 20 16:03:59 XT42 kernel:  ? page_cgroup_ino+0x41/0x70
Aug 20 16:03:59 XT42 kernel:  ? shmem_add_to_page_cache+0x332/0x480
Aug 20 16:03:59 XT42 kernel:  ? shmem_getpage_gfp+0x569/0x810
Aug 20 16:03:59 XT42 kernel:  ? i915_gem_execbuffer2_ioctl+0x8c/0x1f0 [i915]
Aug 20 16:03:59 XT42 kernel:  i915_gem_execbuffer2_ioctl+0xdc/0x1f0 [i915]
Aug 20 16:03:59 XT42 kernel:  ? file_update_time+0xf6/0x140
Aug 20 16:03:59 XT42 kernel:  ? i915_gem_execbuffer_ioctl+0x2b0/0x2b0 [i915]
Aug 20 16:03:59 XT42 kernel:  drm_ioctl_kernel+0xaa/0xf0 [drm]
Aug 20 16:03:59 XT42 kernel:  drm_ioctl+0x201/0x3b0 [drm]
Aug 20 16:03:59 XT42 kernel:  ? i915_gem_execbuffer_ioctl+0x2b0/0x2b0 [i915]
Aug 20 16:03:59 XT42 kernel:  __x64_sys_ioctl+0x83/0xb0
Aug 20 16:03:59 XT42 kernel:  do_syscall_64+0x33/0x40
Aug 20 16:03:59 XT42 kernel:  entry_SYSCALL_64_after_hwframe+0x44/0xa9
Aug 20 16:03:59 XT42 kernel: RIP: 0033:0x7ff2707f5b07
Aug 20 16:03:59 XT42 kernel: Code: c0 75 b5 48 8d 3c 2b e8 17 ff ff ff 85 c0 78 b6 48 89 d8 5b 5d 41 5c c3 66 2e 0f 1f 84 00 00 00 00 00 90 b8 10 00 00 00 >
Aug 20 16:03:59 XT42 kernel: RSP: 002b:00007ffd2300d5c8 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Aug 20 16:03:59 XT42 kernel: RAX: ffffffffffffffda RBX: 00007ffd2300d600 RCX: 00007ff2707f5b07
Aug 20 16:03:59 XT42 kernel: RDX: 00007ffd2300d600 RSI: 0000000040406469 RDI: 000000000000000f
Aug 20 16:03:59 XT42 kernel: RBP: 000000000000000f R08: 0000000001826808 R09: 0000000000000020
Aug 20 16:03:59 XT42 kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 000000000000000c
Aug 20 16:03:59 XT42 kernel: R13: 0000000001270840 R14: 00007ffd2300d600 R15: 00007ff26d5db000
Aug 20 16:03:59 XT42 kernel: Modules linked in: btusb btrtl btbcm btintel bluetooth uvcvideo videobuf2_vmalloc videobuf2_memops videobuf2_v4l2 videobuf2_co>
Aug 20 16:03:59 XT42 kernel:  snd_hda_codec_hdmi libarc4 snd_compress ghash_clmulni_intel ac97_bus snd_pcm_dmaengine snd_hda_intel loop cpufreq_powersave s>
Aug 20 16:03:59 XT42 kernel:  acpi_pad kvm_intel kvm irqbypass v4l2loopback(O) drm videodev mc agpgart backlight fuse i2c_core pstore configfs efivarfs ip_>
Aug 20 16:03:59 XT42 kernel: CR2: 0000000000000160
Aug 20 16:03:59 XT42 kernel: ---[ end trace 1472d792f478134c ]---
Aug 20 16:03:59 XT42 kernel: RIP: 0010:eb_parse+0x293/0x420 [i915]
Aug 20 16:03:59 XT42 kernel: Code: ff 8b 43 58 8d 50 01 48 8d 04 80 48 c1 e0 04 48 03 43 20 89 53 58 48 89 43 48 c7 40 08 00 00 00 80 b8 01 00 00 00 48 8b >
Aug 20 16:03:59 XT42 kernel: RSP: 0018:ffffabf180f73a38 EFLAGS: 00010282
Aug 20 16:03:59 XT42 kernel: RAX: 0000000000000001 RBX: ffff9ee99c955220 RCX: 0000000000006938
Aug 20 16:03:59 XT42 kernel: RDX: 0000000000000005 RSI: ffff9ee9a9398200 RDI: ffff9ee9ab441b00
Aug 20 16:03:59 XT42 kernel: RBP: 00000000000000a8 R08: 0000000000001000 R09: ffff9ee9a359b000
Aug 20 16:03:59 XT42 kernel: R10: ffffabf1808b3000 R11: 000000000000000a R12: ffff9ee99c9551d0
Aug 20 16:03:59 XT42 kernel: R13: ffff9ee9a9398400 R14: ffff9ee9a939ca00 R15: 0000000000000000
Aug 20 16:03:59 XT42 kernel: FS:  00007ff2703cf980(0000) GS:ffff9ef0fd780000(0000) knlGS:0000000000000000
Aug 20 16:03:59 XT42 kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Aug 20 16:03:59 XT42 kernel: CR2: 0000000000000160 CR3: 00000001211e0002 CR4: 00000000003706e0
Aug 20 16:03:59 XT42 kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Aug 20 16:03:59 XT42 kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
```
