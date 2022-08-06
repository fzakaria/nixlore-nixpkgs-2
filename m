From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sat, 06 Aug 2022 06:12:12 +0000
Message-ID: <185297.c1207157390@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1207157390
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] elfutils
  - [x] ~elfutils test workaround: https://sourceware.org/PR29450~ (fixed `binutils`'s `gas` instead)
  - [x] binutils gas fix: https://sourceware.org/PR29451
  - [x] OR enable `.o` stripping in glibc: https://github.com/NixOS/nixpkgs/pull/185537

Fails build with a failure that looks like a `printf` arguments problem and an address range problem:
```
FAIL: run-low_high_pc.sh
========================

[b] main.c
[2d] main

[b] ../sysdeps/i386/start.S
[26] _start
[40] ../sysdeps/x86/abi-note.c
[b52] init.c
[b8e] static-reloc.c
[2dba] _dl_relocate_static_pie
[2dd8] ../sysdeps/i386/crti.S
[2def] _init
lowpc: 8049000, highpc: 8049000lx
../sysdeps/i386/crti.S: [2def] '_init' highpc <= lowpc
FAIL run-low_high_pc.sh (exit status: 255)
```
