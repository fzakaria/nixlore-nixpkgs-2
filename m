From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Tue, 08 Nov 2022 21:45:49 +0000
Message-ID: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `ncdu` from nixpkgs-unstable
2. see the build failure `./zig-cache/o/d0a8ac215165bb11af5e7ef562aa759c/cimport.h:1:10: note: 'locale.h' file not found`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/i4bmvx3d5ihihz0lp1c2hx2qg6wc70n2-ncdu-2.1.2.tar.gz
source root is ncdu-2.1.2
setting SOURCE_DATE_EPOCH to timestamp 1651137660 of file ncdu-2.1.2/ncdu.1
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/kv4p5wk0q5h77fr2f8cbwrdlacffha7p-bash-5.1-p16/bin/bash
zig build -Drelease-safe -Dcpu=baseline
Semantic Analysis [368/983] Semantic Analysis [712/1305] Semantic Analysis [875/1562] Semantic Analysis [979/1666] Semantic Analysis [979/1666] Semantic Analysis [1250/1900] Semantic Analysis [1661/2350] Semantic Analysis [2124/2677] Code Generation [460/2137] std.dwarf.DwarfInfo.scanAllFunctions... Code Generation [1703/2137] std.array_list.ArrayListAligned([]const u8,null).app... LLVM Emit Object... LLVM Emit Object... warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -iframework
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: /nix/store/k5jgin0ppbc2w5mwds67pzx2m68zvm5h-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: -iframework
warning: Unrecognized C flag from NIX_CFLAGS_COMPILE: /nix/store/k5jgin0ppbc2w5mwds67pzx2m68zvm5h-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
error(compilation): clang failed with stderr: /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/src/ncurses_refs.c:5:10: fatal error: 'curses.h' file not found

./src/main.zig:13:11: error: C import failed
const c = @cImport(@cInclude("locale.h"));
          ^
./zig-cache/o/d0a8ac215165bb11af5e7ef562aa759c/cimport.h:1:10: note: 'locale.h' file not found
#include <locale.h>
         ^
ncdu...The following command exited with error code 1:
/nix/store/7j2dckwf5c99y5d5pxjj6mg4ri0vk44a-zig-0.9.1/bin/zig build-exe /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/src/main.zig /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/src/ncurses_refs.
c -lc -lncursesw -OReleaseSafe --cache-dir /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/zig-cache --global-cache-dir /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/Cache/zig --name ncdu -target
native-native -mcpu generic --enable-cache
error: the following build command failed with exit code 1:
/private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/zig-cache/o/05c56e55efc4aa462aac6124ed68e0d7/build /nix/store/7j2dckwf5c99y5d5pxjj6mg4ri0vk44a-zig-0.9.1/bin/zig /private/tmp/nix-build-ncdu-2.1.2.drv-0/
ncdu-2.1.2 /private/tmp/nix-build-ncdu-2.1.2.drv-0/ncdu-2.1.2/zig-cache Cache/zig -Drelease-safe -Dcpu=baseline
make: *** [Makefile:15: release] Error 1
```
### Additional context

built from nixpkgs revision bc5ad970780580ec272b3a6bc5f9bddf4e250d3c

### Notify maintainers

@SuperSandro2000 @pSub

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(os): `"NUR, darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/os/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200273
