From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Tue, 10 Nov 2020 06:00:50 +0000
Message-ID: <103195.c724475813@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-724475813
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling hello world with `NIX_DEBUG=1` in the libX11 shell and a shell from `pkgsStatic.buildPackages.stdenv.cc` gives different output:

libX11:
```
HARDENING: disabled flags: fortify stackprotector strictoverflow format pic pie
extra flags before to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  -Wl\,-dynamic-linker
  -Wl\,/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2
original flags to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  a.c
extra flags after to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  -B/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -B/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/
  -idirafter
  /nix/store/ypih4394q488ljr421x8jak55vmr0ckn-glibc-2.32-dev/include
  -idirafter
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed
  -B/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/
  -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
HARDENING: disabled flags: bindnow relro pie
extra flags before to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  ''
original flags to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  -plugin
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/libexec/gcc/x86_64-unknown-linux-gnu/9.3.0/liblto_plugin.so
  -plugin-opt=/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/libexec/gcc/x86_64-unknown-linux-gnu/9.3.0/lto-wrapper
  -plugin-opt=-fresolution=/run/user/1000/ccafnI4Q.res
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  -plugin-opt=-pass-through=-lc
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  --eh-frame-hdr
  -m
  elf_x86_64
  -dynamic-linker
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib64/ld-linux-x86-64.so.2
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crt1.o
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crti.o
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbegin.o
  -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../..
  -dynamic-linker
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2
  /run/user/1000/ccvJFblT.o
  -lgcc
  --push-state
  --as-needed
  -lgcc_s
  --pop-state
  -lc
  -lgcc
  --push-state
  --as-needed
  -lgcc_s
  --pop-state
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtend.o
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crtn.o
extra flags after to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  -rpath
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -rpath
  /nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
ib/lib
```
`buildPackages.stdenv.cc`
```
HARDENING: disabled flags: pie
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling fortify
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
HARDENING: enabling format
HARDENING: enabling pic
extra flags before to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  -O2
  -D_FORTIFY_SOURCE=2
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fPIC
  -Wl\,-dynamic-linker
  -Wl\,/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2
original flags to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  a.c
extra flags after to /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/bin/gcc:
  -B/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -B/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/
  -idirafter
  /nix/store/ypih4394q488ljr421x8jak55vmr0ckn-glibc-2.32-dev/include
  -idirafter
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed
  -B/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin/
  -Wl\,-rpath
  -Wl\,/nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib64
  -Wl\,-rpath
  -Wl\,/nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
HARDENING: disabled flags: pie
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling bindnow
HARDENING: enabling relro
extra flags before to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  -z
  now
  -z
  relro
original flags to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  -plugin
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/libexec/gcc/x86_64-unknown-linux-gnu/9.3.0/liblto_plugin.so
  -plugin-opt=/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/libexec/gcc/x86_64-unknown-linux-gnu/9.3.0/lto-wrapper
  -plugin-opt=-fresolution=/run/user/1000/ccyVA1vA.res
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  -plugin-opt=-pass-through=-lc
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  --eh-frame-hdr
  -m
  elf_x86_64
  -dynamic-linker
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib64/ld-linux-x86-64.so.2
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crt1.o
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crti.o
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbegin.o
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -L/nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
  -L/nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -L/nix/store/ppfvi0cfcpdr83klw5kx6si2l260n1gh-gcc-wrapper-9.3.0/bin
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64
  -L/nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../..
  -dynamic-linker
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2
  /run/user/1000/ccR6bo1C.o
  -rpath
  /nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib64
  -rpath
  /nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib
  -lgcc
  --push-state
  --as-needed
  -lgcc_s
  --pop-state
  -lc
  -lgcc
  --push-state
  --as-needed
  -lgcc_s
  --pop-state
  /nix/store/j2pvv7vdqkzhasxk5v3kix3xl68nhjgn-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtend.o
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/crtn.o
extra flags after to /nix/store/bnjps68g8ax6abzvys2xpx12imrx8949-binutils-2.31.1/bin/ld:
  -rpath
  /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib
  -rpath
  /nix/store/lhbdlbqbvmnl9842ag62bynmkgbnp3dq-gcc-9.3.0-lib/lib
a.out: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
```
the diff from bad to good:
```diff
1c1,7
< HARDENING: disabled flags: fortify stackprotector strictoverflow format pic pie
---
> HARDENING: disabled flags: pie
> HARDENING: Is active (not completely disabled with "all" flag)
> HARDENING: enabling fortify
> HARDENING: enabling stackprotector
> HARDENING: enabling strictoverflow
> HARDENING: enabling format
> HARDENING: enabling pic
2a9,18
>   -O2
>   -D_FORTIFY_SOURCE=2
>   -fstack-protector-strong
>   --param
>   ssp-buffer-size=4
>   -fno-strict-overflow
>   -Wformat
>   -Wformat-security
>   -Werror=format-security
>   -fPIC
15c31,34
<   -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
---
>   -Wl\,-rpath
>   -Wl\,/nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib64
>   -Wl\,-rpath
>   -Wl\,/nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib
18c37,40
< HARDENING: disabled flags: bindnow relro pie
---
> HARDENING: disabled flags: pie
> HARDENING: Is active (not completely disabled with "all" flag)
> HARDENING: enabling bindnow
> HARDENING: enabling relro
20c42,45
<   ''
---
>   -z
>   now
>   -z
>   relro
25c50
<   -plugin-opt=-fresolution=/run/user/1000/ccafnI4Q.res
---
>   -plugin-opt=-fresolution=/run/user/1000/ccyVA1vA.res
39d63
<   -L/nix/store/7ds0nmrnjgj8wpzcvpdvwp1ajh01n8bn-glibc-2.32-static/lib
50c74,78
<   /run/user/1000/ccvJFblT.o
---
>   /run/user/1000/ccR6bo1C.o
>   -rpath
>   /nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib64
>   -rpath
>   /nix/store/3kxmq0waw5bnl6xn514q7wda6c8a9pgd-shell/lib
69c97,98
< ib/lib
---
> a.out: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/kah5n342wz4i0s9lz9ka4bgz91xa2i94-glibc-2.32/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
>
```
