From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 22:29:09 +0000
Message-ID: <219421.rc1127104988@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1127104988
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -347,6 +355,8 @@ stdenv.mkDerivation {
>        touch "$out/nix-support/libc-cflags"
>        touch "$out/nix-support/libc-ldflags"
>        echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
> +    '' + optionalString includeFortifyHeaders' ''
> +      echo "-isystem ${fortify-headers}/include" >> $out/nix-support/libc-cflags

But a similar thing happens with the `pkgsMusl` variant if I use `-idirafter` instead of `-isystem` (based on 0a575eb with the line in its original place):
```
extra flags before to /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/bin/gcc:
  -pie
  -fPIE
  -fPIC
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -O2
  -U_FORTIFY_SOURCE
  -D_FORTIFY_SOURCE=2
  -fno-strict-overflow
  -Wl\,-dynamic-linker=/nix/store/kzf367gnfsxlk1siars8347dljqqkpmz-musl-1.2.3/lib/ld-musl-x86_64.so.1
original flags to /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/bin/gcc:
  -v
  -x
  c
  code.c
  -O1
  -o
  /nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/bin/test-bin
extra flags after to /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/bin/gcc:
  -B/nix/store/kzf367gnfsxlk1siars8347dljqqkpmz-musl-1.2.3/lib/
  -idirafter
  /nix/store/db2ifa4kihay3mvi5j5239sj4m7nj5jm-fortify-headers-1.1alpine1/include
  -idirafter
  /nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include
  -idirafter
  /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include-fixed
  -B/nix/store/i8xab269w7xykjgg4f6xj379v9mq2wgx-gcc-12.2.0-lib/lib
  -B/nix/store/wj9bdrb498zqvrcijkgwj40wc3rwjbjj-gcc-wrapper-12.2.0/bin/
  -frandom-seed=f4ygis0k6k
  -Wl\,-rpath
  -Wl\,/nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/lib64
  -Wl\,-rpath
  -Wl\,/nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/lib
  -L/nix/store/kzf367gnfsxlk1siars8347dljqqkpmz-musl-1.2.3/lib
  -L/nix/store/i8xab269w7xykjgg4f6xj379v9mq2wgx-gcc-12.2.0-lib/lib
Using built-in specs.
COLLECT_GCC=/nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-musl/12.2.0/lto-wrapper
Target: x86_64-unknown-linux-musl
Configured with:
Thread model: posix
Supported LTO compression algorithms: zlib
gcc version 12.2.0 (GCC)
COLLECT_GCC_OPTIONS='-pie' '-fPIC' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-O2' '-U' '_FORTIFY_SOURCE' '-D' '_FORTIFY_SOURCE=2' '-fno-strict-overflow' '-v' '-O1' '-o' '/nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/bin/test-bin' '-B' '/nix/store/kzf3
67gnfsxlk1siars8347dljqqkpmz-musl-1.2.3/lib/' '-idirafter' '/nix/store/db2ifa4kihay3mvi5j5239sj4m7nj5jm-fortify-headers-1.1alpine1/include' '-idirafter' '/nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include' '-idirafter' '/nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0
/include-fixed' '-B' '/nix/store/i8xab269w7xykjgg4f6xj379v9mq2wgx-gcc-12.2.0-lib/lib' '-B' '/nix/store/wj9bdrb498zqvrcijkgwj40wc3rwjbjj-gcc-wrapper-12.2.0/bin/' '-frandom-seed=f4ygis0k6k' '-L/nix/store/kzf367gnfsxlk1siars8347dljqqkpmz-musl-1.2.3/lib' '-L/nix/store/i8xab269w7xykjgg4f6xj379v9mq2wgx-gcc-12.2.0-lib/lib' '-mtune=gener
ic' '-march=x86-64' '-dumpdir' '/nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/bin/test-bin-'
 /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/libexec/gcc/x86_64-unknown-linux-musl/12.2.0/cc1 -quiet -v -U _FORTIFY_SOURCE -D _FORTIFY_SOURCE=2 -idirafter /nix/store/db2ifa4kihay3mvi5j5239sj4m7nj5jm-fortify-headers-1.1alpine1/include -idirafter /nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include -idiraft
er /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include-fixed code.c -quiet -dumpdir /nix/store/f4ygis0k6kdmycdaps74da05wj1j8x0s-test-bin/bin/test-bin- -dumpbase code.c -dumpbase-ext .c -mtune=generic -march=x86-64 -O2 -O1 -Wformat=1 -Wformat-security -Werror=format-security -ver
sion -fPIC -fstack-protector-strong -fno-strict-overflow -frandom-seed=f4ygis0k6k --param=ssp-buffer-size=4 -o /build/ccMijLpJ.s
GNU C17 (GCC) version 12.2.0 (x86_64-unknown-linux-musl)
        compiled by GNU C version 12.2.0, GMP version 6.2.1, MPFR version 4.2.0, MPC version 1.3.1, isl version isl-0.20-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
ignoring nonexistent directory "/nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/../../../../x86_64-unknown-linux-musl/include"
ignoring duplicate directory "/nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/include
 /nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include
 /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include
 /nix/store/db2ifa4kihay3mvi5j5239sj4m7nj5jm-fortify-headers-1.1alpine1/include
 /nix/store/hcv14gpi8ja7san8sxpkqrrqdgn8a7yn-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include-fixed
End of search list.
```
