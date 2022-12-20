From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 06:00:05 +0000
Message-ID: <206805.c1358877586@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1358877586
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding with 56a3884084df5b4dfbcfac17e1fd0f521412c32a causes X to segfault on my system, with the same backtrace as #170856.

```
[    21.978] (EE) Backtrace:
[    21.979] (EE) 0: /nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/bin/X (OsSigHandler+0x25) [0x5b45d5]
[    21.981] (EE) 1: /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6 (__sigaction+0x50) [0x7f063e5d8bf0]
[    21.982] (EE) 2: /nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/bin/X (InitOutput+0x4e4) [0x4876b4]
[    21.982] (EE) 3: /nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/bin/X (dix_main+0x194) [0x448684]
[    21.984] (EE) 4: /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6 (__libc_start_call_main+0x7e) [0x7f063e5c424e]
[    21.986] (EE) 5: /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6 (__libc_start_main+0x89) [0x7f063e5c4309]
[    21.987] (EE) 6: /nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/bin/X (_start+0x25) [0x431cc5]
[    21.987] (EE)
[    21.987] (EE) Segmentation fault at address 0x61
[    21.987] (EE)
```

I'm happy to test out any workarounds, what do I need to do?
