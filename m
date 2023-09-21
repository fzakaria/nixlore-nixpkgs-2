From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Thu, 21 Sep 2023 09:04:14 +0000
Message-ID: <252348.c1729158737@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1729158737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> machine #   fileSystems."/" =
> machine #     { device = "/dev/disk/by-uuid/e4d167e8-92e1-40fe-bfde-c9d2d0a77b88";
> machine #       fsType = "bcachefs";
> machine #     };
> machine #
> ```
>
> Is this the cause? bcachefs doesn't use `by-uuid` on my system.
>
> When I run the test I get this (with the old bcachefs-tools)
>
> Has me thinking the issue is just UUID detection issues explicity for bcachefs and the installer.
>
> ```
> boot-after-install # starting device mapper and LVM...
> boot-after-install # waiting for device /dev/disk/by-uuid/fd03e3b6-e15c-4c3a-a0de-d4fd7255f7ae to appear.......................
> boot-after-install # Timed out waiting for device /dev/disk/by-uuid/fd03e3b6-e15c-4c3a-a0de-d4fd7255f7ae, trying to mount anyway.
> boot-after-install # mounting /dev/disk/by-uuid/fd03e3b6-e15c-4c3a-a0de-d4fd7255f7ae on /...
> boot-after-install # [   21.973600] raid6: avx2x4   gen() 40388 MB/s
> boot-after-install # [   21.990599] raid6: avx2x2   gen() 33165 MB/s
> boot-after-install # [   22.007600] raid6: avx2x1   gen() 30099 MB/s
> boot-after-install # [   22.007888] raid6: using algorithm avx2x4 gen() 40388 MB/s
> boot-after-install # [   22.024600] raid6: .... xor() 7465 MB/s, rmw enabled
> boot-after-install # [   22.024919] raid6: using avx2x2 recovery algorithm
> boot-after-install # [   22.028340] xor: automatically using best checksumming function   avx
> boot-after-install # ERROR - bcachefs_rust::cmd_mount: Fatal error: "No such file or directory"
> boot-after-install # mount: can't find /mnt-root/ in /proc/mounts
> boot-after-install # stage 2 init script (/mnt-root//nix/store/rx9r100slc17apqafaj8wksi5l05xizv-nixos-system-thatworked-23.11pre-git/init) not found
> boot-after-install # [   23.154552] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
> boot-after-install # [   23.155041] CPU: 0 PID: 1 Comm: init Not tainted 6.5.4 #1-NixOS
> boot-after-install # [   23.155427] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.2-0-gea1b7a073390-prebuilt.qemu.org 04/01/2014
> boot-after-install # [   23.156168] Call Trace:
> boot-after-install # [   23.156345]  <TASK>
> boot-after-install # [   23.156534]  dump_stack_lvl+0x47/0x60
> boot-after-install # [   23.156816]  panic+0x323/0x340
> boot-after-install # [   23.157037]  ? srso_alias_return_thunk+0x5/0x7f
> boot-after-install # [   23.157361]  do_exit+0x959/0xad0
> boot-after-install # [   23.157603]  ? handle_mm_fault+0x9e/0x350
> boot-after-install # [   23.157888]  do_group_exit+0x31/0x80
> boot-after-install # [   23.158145]  __x64_sys_exit_group+0x18/0x20
> boot-after-install # [   23.158444]  do_syscall_64+0x3e/0x90
> boot-after-install # [   23.158685]  entry_SYSCALL_64_after_hwframe+0x6e/0xd8
> boot-after-install # [   23.159051] RIP: 0033:0x7f106ec792ed
> boot-after-install # [   23.159305] Code: 01 48 83 c8 ff c3 0f 1f 80 00 00 00 00 f3 0f 1e fa 48 8b 35 1d 4b 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
> boot-after-install # [   23.160517] RSP: 002b:00007ffdfb750d48 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
> boot-after-install # [   23.160988] RAX: ffffffffffffffda RBX: 00007ffdfb751f04 RCX: 00007f106ec792ed
> boot-after-install # [   23.161467] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
> boot-after-install # [   23.161946] RBP: 0000000000000004 R08: 00007ffdfb750d50 R09: 0000000000000004
> boot-after-install # [   23.162422] R10: e2514faf19dad5ca R11: 0000000000000202 R12: 0000000000000000
> boot-after-install # [   23.162891] R13: 00007ffdfb751130 R14: 0000000000000000 R15: 00007f106eec9000
> boot-after-install # [   23.163365]  </TASK>
> ```
Looks like regression still. Could create the uuid symlink ourself until upstream fixes that?

On my system I still have that for bcachefs:

[root@eva:~]# ls -la /dev/disk/by-uuid/
total 0
drwxr-xr-x 2 root root  80 Sep  5 17:21 .
drwxr-xr-x 8 root root 160 Sep  5 17:21 ..
lrwxrwxrwx 1 root root  10 Sep  5 17:21 0AF4-ECDC -> ../../sda1
lrwxrwxrwx 1 root root  10 Sep  5 17:21 8fafbe10-30b7-4f1a-8acd-eb44266aed3d -> ../../sda2

[root@eva:~]# uname -a
Linux eva 6.4.14 #1-NixOS SMP PREEMPT_DYNAMIC Sat Sep  2 07:14:38 UTC 2023 x86_64 GNU/Linux
