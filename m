From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kvmfr fails to build when compiling kernel with clang
Date: Sat, 07 May 2022 21:26:17 +0000
Message-ID: <171995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171995
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`kvmfr` fails to build when [`boot.kernelPackages`](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=kernelpackages) are compiled using [`clangStdenv`](https://nixos.wiki/wiki/Linux_kernel#Compiling_Linux_with_clang)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure kernel packages to be built using `clangStdenv`
2. Add `kvmfr` to `extraModulePackages`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/pmr335s09s14c9a659ypj9hpndrwspwz-source
source root is source/module
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/mfn04rnz7g57hnj7q7w4c5rbzkya076y-kvmfr-5.16.patch
patching file kvmfr.c
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/s7r5cnjj4zy41g2nql3vf2ivr09wfm5p-bash-5.1-p16/bin/bash KVER=5.17.5 KDIR=/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/build
make -C /nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/build M=/build/source/module modules
make[1]: Entering directory '/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/build'
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: clang version 14.0.1
  You are using:           
  CC [M]  /build/source/module/kvmfr.o
/nix/store/s7r5cnjj4zy41g2nql3vf2ivr09wfm5p-bash-5.1-p16/bin/bash: line 1: gcc: command not found
make[2]: *** [/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/source/scripts/Makefile.build:288: /build/source/module/kvmfr.o] Error 127
make[1]: *** [/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/source/Makefile:1831: /build/source/module] Error 2
make[1]: Leaving directory '/nix/store/l84k6w0w6wjbpq9a56g0nsv1gsq8hmfp-linux-5.17.5-dev/lib/modules/5.17.5/build'
make: *** [Makefile:7: all] Error 2
```

### Expected behavior
Should compile `kvmfr` using same compiler as kernel

### Notify maintainers
@j-brn

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220506_059ae7f`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171995
