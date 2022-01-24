From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Mon, 24 Jan 2022 00:38:49 +0000
Message-ID: <156071.c1019609904@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1019609904
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and it looks like my original bcache test had an error that was masked by the test just running really fast until 1640359f333d8af40bf1f3e7961943ea04c6d1a1 from https://github.com/NixOS/nixpkgs/pull/142747 slightly changed the timing of test command execution.    I created https://github.com/NixOS/nixpkgs/pull/156251 to fix this, which makes the bcache test pass again.

Afer patching in those two PRs, and then this one on top of them, it's now possible to actually try out this change.  Thanks for your patience.

When I run the `bcachefsSimple` test, it fails in the `nixos-install` step during grub install, giving this error message:
```
machine # updating GRUB 2 menu...
machine # installing the GRUB 2 boot loader on /dev/vda...
machine # Installing for i386-pc platform.
machine # /nix/store/hl45qmhb3cdn9b5g7gj7rc7gj54y8rnb-grub-2.06/sbin/grub-install: error: unknown filesystem.
machine # /nix/store/if5r20zqsxzy73yryghd74wvzdk85qj9-install-grub.pl: installation of GRUB on /dev/vda failed: No such file or directory
```
When I run the `bcachefsMulti` test, it hangs during `nixos-install` with several kernel messages like this:
```
machine # [ 4364.384944] INFO: task nix-build:1385 blocked for more than 1245 seconds.
machine # [ 4364.386583]       Tainted: P           O      5.15.16 #1-NixOS
machine # [ 4364.391295] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
machine # [ 4364.393171] task:nix-build       state:D stack:    0 pid: 1385 ppid:  1171 flags:0x00004000
machine # [ 4364.408252] Call Trace:
machine # [ 4364.408927]  <TASK>
machine # [ 4364.409361]  __schedule+0x2dd/0x1470
machine # [ 4364.423964]  ? mutex_lock+0xe/0x30
machine # [ 4364.425034]  schedule+0x44/0xa0
machine # [ 4364.425805]  __closure_sync+0x81/0x210
machine # [ 4364.426529]  bch2_btree_update_start.constprop.0+0x3e4/0x7c0 [bcachefs]
machine # [ 4364.435388]  ? irq_cpu_rmap_notify+0x20/0x20
machine # [ 4364.436453]  bch2_btree_split_leaf+0x61/0x150 [bcachefs]
machine # [ 4364.437777]  ? __bch2_create+0x283/0x460 [bcachefs]
machine # [ 4364.445321]  bch2_trans_commit_error+0x103/0x3a0 [bcachefs]
machine # [ 4364.449637]  ? bch2_trans_iter_exit+0x2a/0x40 [bcachefs]
machine # [ 4364.450968]  __bch2_trans_commit+0x73b/0x920 [bcachefs]
machine # [ 4364.480296]  __bch2_create+0x283/0x460 [bcachefs]
machine # [ 4364.482119]  ? __bch2_create+0xea/0x460 [bcachefs]
machine # [ 4364.483170]  ? bch2_create+0x27/0x50 [bcachefs]
machine # [ 4364.484166]  bch2_create+0x27/0x50 [bcachefs]
machine # [ 4364.491576]  path_openat+0xe35/0x10b0
machine # [ 4364.492385]  do_filp_open+0xa9/0x150
machine # [ 4364.493230]  do_sys_openat2+0x97/0x160
machine # [ 4364.494089]  __x64_sys_openat+0x54/0x90
machine # [ 4364.495991]  do_syscall_64+0x3b/0x90
machine # [ 4364.496819]  entry_SYSCALL_64_after_hwframe+0x44/0xae
machine # [ 4364.508575] RIP: 0033:0x7fd013d63688
machine # [ 4364.509385] RSP: 002b:00007fcfd67fa360 EFLAGS: 00000293 ORIG_RAX: 0000000000000101
machine # [ 4364.510986] RAX: ffffffffffffffda RBX: 00000000000800c1 RCX: 00007fd013d63688
machine # [ 4364.524106] RDX: 00000000000800c1 RSI: 00007fcf8c012770 RDI: 00000000ffffff9c
machine # [ 4364.525764] RBP: 00007fcf8c012770 R08: 0000000000000000 R09: 00007fcf8c00f216
machine # [ 4364.527694] R10: 00000000000001b6 R11: 0000000000000293 R12: 00007fcfd67fa550
machine # [ 4364.529340] R13: 00007fcfd67fa400 R14: 00007fcfd67fa3f0 R15: 00007fcfd67fb3a0
machine # [ 4364.539272]  </TASK>
```
