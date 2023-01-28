From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: box64 with dynarec fails to run almost anything and without dynarec not much more
Date: Sat, 28 Jan 2023 18:12:12 +0000
Message-ID: <213197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213197
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm playing with an Ampere A1 VM from Oracle OCI and so I'm trying to get box64 working (and eventually configure it in binfmt).

`box64` (21.11) running `hello` (21.11) with dynarec
```sh
$ nix run github:NixOS/nixpkgs/nixos-22.11#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.hello)/bin/hello   
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL ATOMICS PageSize:4096
Box64 with Dynarec v0.1.8 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) librt.so.1
Error: PltResolver: Symbol __wprintf_chk(ver 4: __wprintf_chk@GLIBC_2.4) not found, cannot apply R_X86_64_JUMP_SLOT 0x40af50 (0x4022d6) in /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
```
fails

`box64` (21.11) running `hello` (21.11) **without** dynarec
```sh
$ BOX64_DYNAREC=0 nix run github:NixOS/nixpkgs/nixos-22.11#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.hello)/bin/hello
Dynarec is dff
Box64 with Dynarec v0.1.8 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) librt.so.1
Error: PltResolver: Symbol __wprintf_chk(ver 4: __wprintf_chk@GLIBC_2.4) not found, cannot apply R_X86_64_JUMP_SLOT 0x40af50 (0x4022d6) in /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
```
fails also

`box64` (**unstable**) running `hello` (21.11) **with** dynarec:
```sh
$ BOX64_DYNAREC=1 nix run github:NixOS/nixpkgs/nixos-unstable#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.hello)/bin/hello
Dynarec is on
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL ATOMICS PageSize:4096 Cores:4
Box64 with Dynarec v0.2.0 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
Rename process to "hello"
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) libdl.so.2
Using native(wrapped) libutil.so.1
Using native(wrapped) librt.so.1
```
doesn't print "Hello"

`box64` (unstable) running `hello` (21.11) **without** dynarec:
```sh
$ BOX64_DYNAREC=0 nix run github:NixOS/nixpkgs/nixos-unstable#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.hello)/bin/hello
Dynarec is off
Box64 with Dynarec v0.2.0 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/ys4dl9p8f47b6lcl9j4ss7x9dfyfw1x2-hello-2.12.1/bin/hello
Rename process to "hello"
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) libdl.so.2
Using native(wrapped) libutil.so.1
Using native(wrapped) librt.so.1
```
same

It seems I can't run hello with any combinations.
However some programs run with some configurations:

`box64` (22.11) running `**lsd**` (21.11) with dynarec:
```sh
$ BOX64_DYNAREC=1 nix run github:NixOS/nixpkgs/nixos-22.11#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.lsd)/bin/lsd
Dynarec is on
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL ATOMICS PageSize:4096
Box64 with Dynarec v0.1.8 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Using emulated /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
Using native(wrapped) libm.so.6
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) librt.so.1
Error: Global Symbol lstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffffba7fde20 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol stat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffffba7fde58 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstatat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffffba7fdec0 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffffba7fdfb8 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Warning, call to __cxa_thread_atexit_impl(0xffffba7828c0, 0x9363c950, 0xffffba7fe050) ignored
30591|Double SIGSEGV (code=1, pc=0xffffbb02874c, addr=0xffffffffffffffe8)!
```
fail

`box64` (22.11) running `lsd` (21.11) **without** dynarec:
```sh
$ BOX64_DYNAREC=0 nix run github:NixOS/nixpkgs/nixos-22.11#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.lsd)/bin/lsd /
Dynarec is dff
Box64 with Dynarec v0.1.8 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
argv[1]="/"
Using emulated /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
Using native(wrapped) libm.so.6
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) librt.so.1
Error: Global Symbol lstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff872bfe20 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol stat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff872bfe58 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstatat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff872bfec0 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff872bffb8 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Warning, call to __cxa_thread_atexit_impl(0xffff872448c0, 0x7cb97800, 0xffff872c0050) ignored
 in   out   result
```
kinda work, but prints my current directory, not `/` as instructed

`box64` (**unstable**) running `lsd` (21.11) **with** dynarec:
```sh
$ BOX64_DYNAREC=1 nix run github:NixOS/nixpkgs/nixos-unstable#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.lsd)/bin/lsd /
Dynarec is on
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL ATOMICS PageSize:4096 Cores:4
Box64 with Dynarec v0.2.0 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
argv[1]="/"
Rename process to "lsd"
Using emulated /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
Using native(wrapped) libm.so.6
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) libdl.so.2
Using native(wrapped) libutil.so.1
Using native(wrapped) librt.so.1
Error: Global Symbol lstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff89f1ee20 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol stat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff89f1ee58 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstatat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff89f1eec0 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Warning, call to __cxa_thread_atexit_impl(0xffff89ea38c0, 0xa5ccb760, 0xffff89f1f050) ignored
32193|Double SIGSEGV (code=1, pc=0xffff8a6a56a8, addr=0xffffffffffffffe8)!
```
fails


`box64` (unstable) running `lsd` (21.11) **without** dynarec:
```sh
$ BOX64_DYNAREC=0 nix run github:NixOS/nixpkgs/nixos-unstable#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.11#legacyPackages.x86_64-linux.lsd)/bin/lsd /
Dynarec is off
Box64 with Dynarec v0.2.0 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
argv[1]="/"
Rename process to "lsd"
Using emulated /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libgcc_s.so.1
Using native(wrapped) libm.so.6
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) libdl.so.2
Using native(wrapped) libutil.so.1
Using native(wrapped) librt.so.1
Error: Global Symbol lstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff867bfe20 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol stat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff867bfe58 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Error: Global Symbol fstatat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff867bfec0 ((nil)) in /nix/store/4qn94ndggwrm82wl03hw0g31isqzgryi-lsd-0.23.1/bin/lsd
Warning, call to __cxa_thread_atexit_impl(0xffff867448c0, 0x9df3d050, 0xffff867c0050) ignored
 bin   boot   dev   etc   home   lib   mnt   nix   opt   proc   root   run   srv   sys   tmp   usr   var
```
It works!!!

`box64` (unstable) running `lsd` (**21.05**) **with** dynarec:
```sh
$ BOX64_DYNAREC=1 nix run github:NixOS/nixpkgs/nixos-unstable#box64 $(nix build --no-link --print-out-paths github:NixOS/nixpkgs/nixos-22.05#legacyPackages.x86_64-linux.lsd)/bin/lsd /
Dynarec is on
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL ATOMICS PageSize:4096 Cores:4
Box64 with Dynarec v0.2.0 nogit built on Jan  1 1980 00:00:00
Using default BOX64_LD_LIBRARY_PATH: ./:lib/:lib64/:x86_64/:bin64/:libs64/
Using default BOX64_PATH: ./:bin/
Counted 60 Env var
Looking for /nix/store/4v62aycnvavas0sl1mr6h0kc323pcsd0-lsd-0.21.0/bin/lsd
argv[1]="/"
Rename process to "lsd"
Using emulated /nix/store/b2hc0i92l22ir2kavnjn3z5z6mzabbvm-glibc-2.34-210/lib/libgcc_s.so.1
Using native(wrapped) libm.so.6
Using native(wrapped) libc.so.6
Using native(wrapped) ld-linux-x86-64.so.2
Using native(wrapped) libpthread.so.0
Using native(wrapped) libdl.so.2
Using native(wrapped) libutil.so.1
Using native(wrapped) librt.so.1
Error: Global Symbol fstatat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff8ae45998 ((nil)) in /nix/store/4v62aycnvavas0sl1mr6h0kc323pcsd0-lsd-0.21.0/bin/lsd
Error: Global Symbol lstat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff8ae467f0 ((nil)) in /nix/store/4v62aycnvavas0sl1mr6h0kc323pcsd0-lsd-0.21.0/bin/lsd
Error: Global Symbol stat64 not found, cannot apply R_X86_64_GLOB_DAT @0xffff8ae46c68 ((nil)) in /nix/store/4v62aycnvavas0sl1mr6h0kc323pcsd0-lsd-0.21.0/bin/lsd
Warning, call to __cxa_thread_atexit_impl(0xffff8ad3dcd0, 0xa01c3e58, 0xffff8ae47048) ignored
 bin   boot   dev   etc   home   lib   mnt   nix   opt   proc   root   run   srv   sys   tmp   usr   var
```
This one works! with Dynarec \o/

Am I doing things wrong? This is the first time I play with `box64`.

@gador  @OPNA2608

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213197
