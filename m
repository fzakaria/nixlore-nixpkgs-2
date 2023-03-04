From: "Costabo1" <Costabo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libliftoff Project version: 0.5.0-dev
Date: Sat, 04 Mar 2023 21:25:02 +0000
Message-ID: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571
X-GitHub-Login: Costabo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Trying to use flake.nix to build nixos with hyprland wm for my raberrypi4
2. nixos-rebuild switch --show-trace
### Build log
building the system configuration...
error: builder for '/nix/store/dc175rzn9zfb4zyzy2jhp02qd6sfhzki-libliftoff-0.5.0-dev.drv' failed with exit code 1;
       last 10 log lines:
       > [8/38] Compiling C object example/simple.p/common.c.o
       > FAILED: example/simple.p/common.c.o
       > gcc -Iexample/simple.p -Iexample -I../example -I../include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -Werror -std=c11 -Wundef -Wmissing-prototypes -Walloca -Wdeclaration-after-statement -Wfloat-conversion -Wsign-conversion -Wno-missing-braces -Wno-unused-parameter -isystem/nix/store/fk97vrlkp8d1a0xmxwggp4wyraadpp4d-libdrm-2.4.114-dev/include/libdrm -MD -MQ example/simple.p/common.c.o -MF example/simple.p/common.c.o.d -o example/simple.p/common.c.o -c ../example/common.c
       > ../example/common.c: In function 'pick_crtc':
       > ../example/common.c:54:29: error: conversion to 'uint32_t' {aka 'unsigned int'} from 'int' may change the sign of the result [-Werror=sign-conversion]
       >    54 |     if (enc->possible_crtcs & (1 << j)) {
       >       |                             ^
       > cc1: all warnings being treated as errors
       > [9/38] Compiling C object example/simple.p/simple.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/dc175rzn9zfb4zyzy2jhp02qd6sfhzki-libliftoff-0.5.0-dev.drv'.
error: 1 dependencies of derivation '/nix/store/qyz46ddxz1y24lf8lzq51ab3nima2fmb-wlroots-hyprland-hidpi-2023-03-02_5ae17de.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fn9bh09lmvpgabwa0rl52vhn4i4spg28-hyprland-0.22.0+date=2023-03-04_5184b54.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sx4bpmhrn8xw4w87356v87a8ynzvklw5-desktops.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7f71zp0xh5d86flkvdq1swb1d81iyq90-hyprland-0.22.0+date=2023-03-04_5184b54_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bjh7lgykb9rslhphjawx03mdjhczaq95-hyprland-share-picker-0.pre+date=2023-02-11_2fa7e34.drv' failed to build
error: 1 dependencies of derivation '/nix/store/45y87rym0147azvh96zvcsld47hsvbjw-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1nh4d3z6447pjb7ilxxj3jgagb03hq53-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7lkd5cva2xpaii0ddancmwg1mv52vii1-nixos-system-Nixos-23.05.20230301.a08d697.drv' failed to build
```
log here if short otherwise a link to a gist
```
nix log /nix/store/dc175rzn9zfb4zyzy2jhp02qd6sfhzki-libliftoff-0.5.0-dev.dr
v
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3n1w0rc8ybp1h83khh2n2b3hbym01dvx-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/lqlckzkvxsvqwjn9c03wjfj7barnnmrn-liblift>
The Meson build system
Version: 1.0.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: libliftoff
Project version: 0.5.0-dev
C compiler for the host machine: gcc (gcc 9.5.0 "gcc (GCC) 9.5.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: aarch64
Host machine cpu: aarch64
Compiler for C supports arguments -Wundef: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -Walloca: YES
Compiler for C supports arguments -Wdeclaration-after-statement: YES
Compiler for C supports arguments -Wfloat-conversion: YES
Compiler for C supports arguments -Wsign-conversion: YES
Compiler for C supports arguments -Wno-missing-braces: YES
Compiler for C supports arguments -Wno-unused-parameter: YES
Found pkg-config: /nix/store/q196iiqlclci29zy8jkpiphmk3l8xwiq-pkg-config-wrapper-0.29.2/bin/pkg-con>
Run-time dependency libdrm found: YES 2.4.114
Build targets in project: 13

libliftoff 0.5.0-dev

  User defined options
    auto_features: enabled
    bindir       : /nix/store/lqlckzkvxsvqwjn9c03wjfj7barnnmrn-libliftoff-0.5.0-dev/bin
    buildtype    : plain
    includedir   : /nix/store/lqlckzkvxsvqwjn9c03wjfj7barnnmrn-libliftoff-0.5.0-dev/include

### Additional context
New to Nixos eco-system, still learning to use flake.nix properly. maybe I missed sth in my  .nix
Any guidance to install hyprland with flake.nix properly will help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219571
