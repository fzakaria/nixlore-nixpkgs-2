From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel bug in Radeon graphics driver (Linux 5.10.77)
Date: Fri, 12 Nov 2021 19:57:34 +0000
Message-ID: <145675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145675
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On boot, the radeon driver in the kernel appears to be crashing shortly after the display manager (both lightdm and gnome) starts. I'm currently working around the issue by using a newer kernel with the following configuration snippet:
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_5_14;
}
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot a system with the following configuration on my old hardware (`lspci` output below): https://github.com/crawford/machines/blob/main/pepcon.nix.

### Expected behavior
The radeon driver worked before 5.10.77, though due to some fat-fingering on my part I cannot tell you the prior working version.

### Screenshots
```
Nov 09 13:40:19 pepcon kernel: BUG: unable to handle page fault for address: 0000000080000068
Nov 09 13:40:19 pepcon kernel: #PF: supervisor read access in kernel mode
Nov 09 13:40:19 pepcon kernel: #PF: error_code(0x0000) - not-present page
Nov 09 13:40:19 pepcon kernel: PGD 800000012170a067 P4D 800000012170a067 PUD 0
Nov 09 13:40:19 pepcon kernel: Oops: 0000 [#1] SMP PTI
Nov 09 13:40:19 pepcon kernel: CPU: 7 PID: 1665 Comm: gnome-she:rcs0 Tainted: G        W I       5.10.77 #1-NixOS
Nov 09 13:40:19 pepcon kernel: Hardware name: Gigabyte Technology Co., Ltd. X58A-UD3R/X58A-UD3R, BIOS FA 04/20/2010
Nov 09 13:40:19 pepcon kernel: RIP: 0010:dma_fence_wait_timeout+0x31/0xd0
Nov 09 13:40:19 pepcon kernel: Code: 55 53 48 85 d2 0f 88 a7 00 00 00 48 89 fd 89 f3 49 89 d4 e8 f1 16 24 00 66 66 66 66 90 48 8b 45 08 0f b6 f3 4c 89 e2 48 89 ef <48> 8b 40 28 48 85 c0 74 75 e8 11 97 61 00 49 89>
Nov 09 13:40:19 pepcon kernel: RSP: 0018:ffffc2cbc1d4fae0 EFLAGS: 00010246
Nov 09 13:40:19 pepcon kernel: RAX: 0000000080000040 RBX: 0000000000000001 RCX: 0000000000000001
Nov 09 13:40:19 pepcon kernel: RDX: 7fffffffffffffff RSI: 0000000000000001 RDI: ffff9f899d732400
Nov 09 13:40:19 pepcon kernel: RBP: ffff9f899d732400 R08: 0000000000000000 R09: ffffc2cbc0d85600
Nov 09 13:40:19 pepcon kernel: R10: ffff9f89c0db3000 R11: ffffc2cbc1d4fb60 R12: 7fffffffffffffff
Nov 09 13:40:19 pepcon kernel: R13: 0000000000000001 R14: ffff9f898f5b4018 R15: 0000000000000000
Nov 09 13:40:19 pepcon kernel: FS:  00007f4d7a933640(0000) GS:ffff9f8b93bc0000(0000) knlGS:0000000000000000
Nov 09 13:40:19 pepcon kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Nov 09 13:40:19 pepcon kernel: CR2: 0000000080000068 CR3: 0000000121752000 CR4: 00000000000006e0
Nov 09 13:40:19 pepcon kernel: Call Trace:
Nov 09 13:40:19 pepcon kernel:  radeon_sync_resv+0x40/0x110 [radeon]
Nov 09 13:40:19 pepcon kernel:  radeon_cs_sync_rings+0x55/0x70 [radeon]
Nov 09 13:40:19 pepcon kernel:  radeon_cs_ioctl+0x539/0x760 [radeon]
Nov 09 13:40:19 pepcon kernel:  ? newidle_balance+0x282/0x3c0
Nov 09 13:40:19 pepcon kernel:  ? radeon_cs_parser_init+0x20/0x20 [radeon]
Nov 09 13:40:19 pepcon kernel:  drm_ioctl_kernel+0xaa/0xf0 [drm]
Nov 09 13:40:19 pepcon kernel:  drm_ioctl+0x201/0x3b0 [drm]
Nov 09 13:40:19 pepcon kernel:  ? radeon_cs_parser_init+0x20/0x20 [radeon]
Nov 09 13:40:19 pepcon kernel:  ? selinux_file_ioctl+0x135/0x230
Nov 09 13:40:19 pepcon kernel:  radeon_drm_ioctl+0x49/0x80 [radeon]
Nov 09 13:40:19 pepcon kernel:  __x64_sys_ioctl+0x83/0xb0
Nov 09 13:40:19 pepcon kernel:  do_syscall_64+0x33/0x40
Nov 09 13:40:19 pepcon kernel:  entry_SYSCALL_64_after_hwframe+0x44/0xa9
Nov 09 13:40:19 pepcon kernel: RIP: 0033:0x7f4d97793b17
Nov 09 13:40:19 pepcon kernel: Code: c0 75 b5 48 8d 3c 2b e8 17 ff ff ff 85 c0 78 b6 48 89 d8 5b 5d 41 5c c3 66 2e 0f 1f 84 00 00 00 00 00 90 b8 10 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d 29 73 0c 00>
Nov 09 13:40:19 pepcon kernel: RSP: 002b:00007f4d7a9325c8 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
Nov 09 13:40:19 pepcon kernel: RAX: ffffffffffffffda RBX: 0000000001de9588 RCX: 00007f4d97793b17
Nov 09 13:40:19 pepcon kernel: RDX: 0000000001de9588 RSI: 00000000c0206466 RDI: 000000000000000f
Nov 09 13:40:19 pepcon kernel: RBP: 00000000c0206466 R08: 0000000000000000 R09: 0000000000000000
Nov 09 13:40:19 pepcon kernel: R10: 0000000000000000 R11: 0000000000000246 R12: 0000000001da33b0
Nov 09 13:40:19 pepcon kernel: R13: 000000000000000f R14: 0000000001ded650 R15: 0000000001da3350
Nov 09 13:40:19 pepcon kernel: Modules linked in: af_packet xt_CHECKSUM xt_MASQUERADE ipt_REJECT nf_reject_ipv4 ip6table_mangle iptable_mangle xt_set ip_set_hash_net ip_set nfnetlink cmac algif_hash algif_skciphe>
Nov 09 13:40:19 pepcon kernel:  button i7core_edac soundcore edac_core acpi_cpufreq ip6table_filter ip6_tables sch_fq_codel iptable_filter ctr atkbd libps2 serio loop tap macvlan bridge stp llc tun kvm_intel kvm >
Nov 09 13:40:19 pepcon kernel: CR2: 0000000080000068
Nov 09 13:40:19 pepcon kernel: ---[ end trace 8589b24b61352d35 ]---
Nov 09 13:40:19 pepcon kernel: RIP: 0010:dma_fence_wait_timeout+0x31/0xd0
Nov 09 13:40:19 pepcon kernel: Code: 55 53 48 85 d2 0f 88 a7 00 00 00 48 89 fd 89 f3 49 89 d4 e8 f1 16 24 00 66 66 66 66 90 48 8b 45 08 0f b6 f3 4c 89 e2 48 89 ef <48> 8b 40 28 48 85 c0 74 75 e8 11 97 61 00 49 89>
Nov 09 13:40:19 pepcon kernel: RSP: 0018:ffffc2cbc1d4fae0 EFLAGS: 00010246
Nov 09 13:40:19 pepcon kernel: RAX: 0000000080000040 RBX: 0000000000000001 RCX: 0000000000000001
Nov 09 13:40:19 pepcon kernel: RDX: 7fffffffffffffff RSI: 0000000000000001 RDI: ffff9f899d732400
Nov 09 13:40:19 pepcon kernel: RBP: ffff9f899d732400 R08: 0000000000000000 R09: ffffc2cbc0d85600
Nov 09 13:40:19 pepcon kernel: R10: ffff9f89c0db3000 R11: ffffc2cbc1d4fb60 R12: 7fffffffffffffff
Nov 09 13:40:19 pepcon kernel: R13: 0000000000000001 R14: ffff9f898f5b4018 R15: 0000000000000000
Nov 09 13:40:19 pepcon kernel: FS:  00007f4d7a933640(0000) GS:ffff9f8b93bc0000(0000) knlGS:0000000000000000
Nov 09 13:40:19 pepcon kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Nov 09 13:40:19 pepcon kernel: CR2: 0000000080000068 CR3: 0000000121752000 CR4: 00000000000006e0
```
```
03:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] RV770 [Radeon HD 4850] [1002:9442]
        Subsystem: Gigabyte Technology Co., Ltd Device [1458:21b4]
        Kernel driver in use: radeon
        Kernel modules: radeon
```
### Additional context
As noted above, Linux 5.14.16 works correctly.

### Notify maintainers
@kalbasit

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.16, NixOS, 21.05.4051.9e86f5f7a19 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"machines, nixos-21.05.4051.9e86f5f7a19, nixos-hardware"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145675
