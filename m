From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel NULL pointer dereference with 5.11.21+
Date: Wed, 26 May 2021 13:06:02 +0000
Message-ID: <124403.c848753064@nixpkgs.nixlore.dev>
In-Reply-To: <124403@nixpkgs.nixlore.dev>
References: <124403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124403#issuecomment-848753064
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, switching to `boot.kernelPackages = pkgs.linuxPackages_zen;` (for example) resolved the problem for me on nix unstable.

Note: The system still boots up if I wait long enough.

dmesg shows: (reverse log)
```
Call Trace:
CR2: 0000000000000008 CR3: 00000001129f6004 CR4: 00000000003706e0
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
FS:  00007fce5641ff80(0000) GS:ffff8fdc10780000(0000) knlGS:0000000000000000
R13: 0000000000000000 R14: 00000000000fffff R15: 0000000000000003
R10: 00000000001280b2 R11: ffff8fccc1ac3700 R12: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000001 R09: 0000000000000000
RDX: 0000000000000000 RSI: 00000000000fffff RDI: ffff8fccc1ac3700
RAX: 0000000000000000 RBX: 00000001280b2003 RCX: 0000000000000024
RSP: 0018:ffffb6d34983fa30 EFLAGS: 00010246
Code: 0a 00 00 02 0f 85 17 02 00 00 4c 89 d3 48 c1 e3 0c 4c 09 fb 4d 85 c0 0f 84 2e 01 00 00 45 31 e4 31 ed 45 31 c9 4d 85 e4 75 66 <41> 8b 55 08 41 8b 45 0c 49 8b 5d 00 89 d1 48 89 c6 81 e1 ff 0f 00
RIP: 0010:__domain_mapping+0xa7/0x3a0
Hardware name: TUXEDO InfinityBook Pro 15 v4/N150ZU                          , BIOS 1.07.10RTR1 10/09/2019
CPU: 6 PID: 1610 Comm: systemd-udevd Tainted: P      D    O      5.10.37 #1-NixOS
Oops: 0000 [#2] SMP NOPTI
PGD 0 P4D 0
#PF: error_code(0x0000) - not-present page
#PF: supervisor read access in kernel mode
BUG: kernel NULL pointer dereference, address: 0000000000000008
````

And attached is a [kernel.log](https://github.com/NixOS/nixpkgs/files/6546929/kernel.log) logs around the time the bug shows up
