From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Use response-expanded params in pie test
Date: Wed, 05 Jul 2023 22:27:32 +0000
Message-ID: <239331.c1622615204@nixpkgs.nixlore.dev>
In-Reply-To: <239331@nixpkgs.nixlore.dev>
References: <239331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239331#issuecomment-1622615204
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after 
```diff
diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 43e8e7a21426..18b3e06e6d8a 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -10,6 +10,7 @@ let
   staticLibc = lib.optionalString (stdenv.hostPlatform.libc == "glibc") "-L ${glibc.static}/lib";
   emulator = stdenv.hostPlatform.emulator buildPackages;
 in stdenv.mkDerivation {
+  hardeningEnable = [ "pie" ];
   name = "cc-wrapper-test";
 
   buildCommand = ''
```

`tests.cc-wrapper-clang`
```
HARDENING: disabled flags:
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling CFlags -fPIE
HARDENING: enabling LDFlags -pie
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
  ''
original flags to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
  -v
extra flags after to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
  ''
clang version 11.1.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin
HARDENING: disabled flags:
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling CFlags -fPIE
HARDENING: enabling LDFlags -pie
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang++:
  ''
original flags to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang++:
  -v
extra flags after to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang++:
  ''
clang version 11.1.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler builds valid static C binaries... ok
checking whether cc-wrapper accepts -- followed by positional (file) args...clang-11: [0;1;35mwarning: [0margument unused during compilation: '-pie' [-Wunused-command-line-argument][0m
ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
Check whether -nostdinc and -nostdinc++ is handled correctlyHARDENING: disabled flags:
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling CFlags -fPIE
HARDENING: enabling LDFlags -pie
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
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
  -Wl\,-dynamic-linker=/nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/ld-linux-x86-64.so.2
  -target
  x86_64-unknown-linux-gnu
original flags to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
  -I
  std-include
  -nostdinc
  -o
  nostdinc-main
  /nix/store/va2gi0b4anx04khqcrwfip1yljcc708f-nostdinc-main.c
extra flags after to /nix/store/mr6h6gd4ajdj4179widb426xcqlbn757-clang-11.1.0/bin/clang:
  -B/nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/
  -B/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0
  --gcc-toolchain=/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0
  -B/nix/store/v6bnmyq3ggdvkqx5q243z4f2x37nw8wi-clang-11.1.0-lib/lib
  -resource-dir=/nix/store/qpkj8paa1laddyqgjq98irar7576wwsn-clang-wrapper-11.1.0/resource-root
  -B/nix/store/qpkj8paa1laddyqgjq98irar7576wwsn-clang-wrapper-11.1.0/bin/
  -frandom-seed=nffi64h3h3
  -isystem
  /nix/store/18kw9s86yqr8jyjnwcnbwxbmqn06c32s-compiler-rt-libc-11.1.0-dev/include
  -isystem
  /nix/store/18kw9s86yqr8jyjnwcnbwxbmqn06c32s-compiler-rt-libc-11.1.0-dev/include
  -Wl\,-rpath
  -Wl\,/nix/store/nffi64h3h358dv5y84b3sdyca1wfa2ww-cc-wrapper-test/lib
  -L/nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0
  -L/nix/store/fblsig67qz74j7h5i96y7pd7cmpvi9gk-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0//lib
  -L/nix/store/m9pgasdwdhkjmbfyi3bkbaqd6zxjckzl-gcc-12.3.0-libgcc/lib
  -L/nix/store/v6bnmyq3ggdvkqx5q243z4f2x37nw8wi-clang-11.1.0-lib/lib
HARDENING: disabled flags:
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling relro
HARDENING: enabling LDFlags -pie
HARDENING: enabling bindnow
extra flags before to /nix/store/f9c46ww2ix03j1ldk2fxqmim87xh1z65-binutils-2.40/bin/ld:
  -z
  relro
  -pie
  -z
  now
original flags to /nix/store/f9c46ww2ix03j1ldk2fxqmim87xh1z65-binutils-2.40/bin/ld:
  -pie
  --eh-frame-hdr
  -m
  elf_x86_64
  -o
  nostdinc-main
  /nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/Scrt1.o
  /nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/crti.o
  /nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/crtbeginS.o
  -L/nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0
  -L/nix/store/fblsig67qz74j7h5i96y7pd7cmpvi9gk-gcc-12.3.0-lib/x86_64-unknown-linux-gnu/lib
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0//lib
  -L/nix/store/m9pgasdwdhkjmbfyi3bkbaqd6zxjckzl-gcc-12.3.0-libgcc/lib
  -L/nix/store/v6bnmyq3ggdvkqx5q243z4f2x37nw8wi-clang-11.1.0-lib/lib
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0/../../../../lib64
  -L/nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0/../../..
  -dynamic-linker=/nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/ld-linux-x86-64.so.2
  /build/va2gi0b4anx04khqcrwfip1yljcc708f-nostdinc-main-79a6a6.o
  -rpath
  /nix/store/nffi64h3h358dv5y84b3sdyca1wfa2ww-cc-wrapper-test/lib
  -lgcc
  --as-needed
  -lgcc_s
  --no-as-needed
  -lc
  -lgcc
  --as-needed
  -lgcc_s
  --no-as-needed
  /nix/store/2mvclll52f5gi6qfikdnv7a8yfjy5ijz-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0/crtendS.o
  /nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib/crtn.o
extra flags after to /nix/store/f9c46ww2ix03j1ldk2fxqmim87xh1z65-binutils-2.40/bin/ld:
  -rpath
  /nix/store/7dy16x1zkdbjahbqnjv918ky950l7als-glibc-2.37-8/lib
  -rpath
  /nix/store/m9pgasdwdhkjmbfyi3bkbaqd6zxjckzl-gcc-12.3.0-libgcc/lib
clang-11: [0;1;35mwarning: [0mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
checking whether sanitizers are fully functional... ok
```
