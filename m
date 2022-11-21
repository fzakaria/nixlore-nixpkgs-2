From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Mon, 21 Nov 2022 17:22:57 +0000
Message-ID: <200273.c1322406565@nixpkgs.nixlore.dev>
In-Reply-To: <200273@nixpkgs.nixlore.dev>
References: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273#issuecomment-1322406565
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this error on x86_64-darwin for `staging-next` (eb29401d):
```
this derivation will be built:
  /nix/store/1m33y2hrci4pr76vb8y6avjvp21g059f-ncdu-2.2.1.drv
building '/nix/store/1m33y2hrci4pr76vb8y6avjvp21g059f-ncdu-2.2.1.drv'...
unpacking sources
unpacking source archive /nix/store/svq0069g9kf3vgkf4awjh02kbharhgsq-ncdu-2.2.1.tar.gz
source root is ncdu-2.2.1
setting SOURCE_DATE_EPOCH to timestamp 1666678440 of file ncdu-2.2.1/ncdu.1
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/1bsjl5incfnszv7scdh4d02sh45vw2w1-bash-5.1-p16/bin/bash
zig build -Drelease-safe -Dcpu=baseline
LLVM Emit Object... Semantic Analysis... Semantic Analysis [66/148] Semantic Analysis [102/416] Semantic Analysis [275/734] Semantic Analysis [391/993] Semantic Analysis [543/1213] Semantic Analysis [712/1304] Semantic Analysis [712/1332] Semantic Analysis [712/1340] Semantic Analysis [800/1532] Semantic Analysis [934/1633] Semantic Analysis [935/1633] Semantic Analysis [977/1662] Semantic Analysis [982/1675] Semantic Analysis [982/1675] Semantic Analysis [982/1675] Semantic Analysis [982/1675] Semantic Analysis [1139/1815] Semantic Analysis [1261/1913] Semantic Analysis [1410/2086] Semantic Analysis [1612/2309] Semantic Analysis [1675/2364] Semantic Analysis [1801/2491] Semantic Analysis [1998/2616] Semantic Analysis [2140/2692] Code Generation [0/2146] Code Generation [410/2146] std.sort.sort... Code Generation [830/2146] std.mem.Allocator.reallocAdvancedWithRetAddr... Code Generation [1325/2146] std.hash_map.HashMapUnmanaged([]const u8,std.build.A... Code Generation [1753/2146] std.fmt.allocPrint... LLVM Emit Object... LLVM Emit Object... warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -iframework
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: /nix/store/zvr4wypbgskhhw9cawfn7mmxfa75nh8f-swift-corefoundation-unstable-2018-09-14/Library/Frameworks
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -iframework
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: /nix/store/zvr4wypbgskhhw9cawfn7mmxfa75nh8f-swift-corefoundation-unstable-2018-09-14/Library/Frameworks
error(compilation): clang failed with stderr: /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/src/ncurses_refs.c:5:10: fatal error: 'curses.h' file not found

LLVM Emit Object... Semantic Analysis... Semantic Analysis [76/134] Semantic Analysis [79/477] Semantic Analysis [351/716] Semantic Analysis [612/883] ./src/main.zig:14:11: error: C import failed
const c = @cImport(@cInclude("locale.h"));
          ^
./zig-cache/o/356c67affaf769d60b57bfe8a19c5ea1/cimport.h:1:10: note: 'locale.h' file not found
#include <locale.h>
         ^
ncdu...The following command exited with error code 1:
/nix/store/cp0qiwlf7amjl2v65w631l8h0vl11s67-zig-0.9.1/bin/zig build-exe /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/src/main.zig /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/src/ncurses_refs.c -lc -lncursesw -OReleaseSafe --cache-dir /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/zig-cache --global-cache-dir /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/Cache/zig --name ncdu -target native-native -mcpu x86_64 --enable-cache
error: the following build command failed with exit code 1:
/private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/zig-cache/o/4d788ca669675035286d6f3818e58d66/build /nix/store/cp0qiwlf7amjl2v65w631l8h0vl11s67-zig-0.9.1/bin/zig /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1 /private/tmp/nix-build-ncdu-2.2.1.drv-0/ncdu-2.2.1/zig-cache Cache/zig -Drelease-safe -Dcpu=baseline
make: *** [Makefile:15: release] Error 1
error: builder for '/nix/store/1m33y2hrci4pr76vb8y6avjvp21g059f-ncdu-2.2.1.drv' failed with exit code 2
```
I'm not sure the issue is gone. Just to be precise, I'm seeing the same issue with the latest master, too.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(nknezevi1): `""`
 - nixpkgs: `/nix/store/dhs1yrizav0nzxxl4hafgdfxdgfwx35b-nixpkgs-src`
 ```
