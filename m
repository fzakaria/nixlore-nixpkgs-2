From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Element / Electron segfaults or aborts randomly when starting
Date: Sun, 03 Sep 2023 18:18:52 +0000
Message-ID: <226301.c1704367938@nixpkgs.nixlore.dev>
In-Reply-To: <226301@nixpkgs.nixlore.dev>
References: <226301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226301#issuecomment-1704367938
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing is happening with `logseq`: (output of `dmesg`)
```
[202664.173447] .electron-wrapp[268681]: segfault at 166d70001048 ip 0000564811e5de03 sp 00007ffd964e1320 error 27 in .electron-wrapped[56480e4cd000+79e6000] likely on CPU 2 (core 4, socket 0)
[202664.173474] Code: e6 20 4c 09 c6 f7 c6 fe 3f 00 00 74 3e f7 c6 00 c0 ff 07 75 05 48 85 ff 74 47 48 85 c0 48 0f 44 c2 48 85 c9 74 04 48 89 51 08 <48> c7 42 08 00 00 00 00 48 89 d1 4d 85 f6 75 b2 48 85 c0 74 05 48
```
Overriding `electron` to `electron_24` solves the problem.
