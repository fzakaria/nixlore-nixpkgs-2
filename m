From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_xanmod_latest.ddcci-driver
Date: Tue, 25 Jul 2023 14:39:41 +0000
Message-ID: <245395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245395
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *[linuxKernel.packages.linux_xanmod_latest.ddcci-driver](https://search.nixos.org/packages?channel=unstable&show=linuxKernel.packages.linux_xanmod_latest.ddcci-driver&from=0&size=50&sort=relevance&type=packages&query=ddcci)* or [linuxKernel.packages.linux_xanmod_stable.ddcci-driver](https://search.nixos.org/packages?channel=unstable&show=linuxKernel.packages.linux_xanmod_latest.ddcci-driver&from=0&size=50&sort=relevance&type=packages&query=ddcci)

### Build log

```console
$ nix log /nix/store/bql6fb6gjwns4zhfq7nllv21a82lch06-ddcci-driver-6.4.1-0.4.3.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/bql6fb6gjwns4zhfq7nllv21a82lch06-ddcci-driver-6.4.1-0.4.3.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/09wv22sw8v39n7msdkcvdh41vgz079wv-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/z8xd0s8k917agi98wprma324khzq4f4h-kernel-6.2-6.3.patch
patching file ddcci/ddcci.c
patching file dkms.conf
patching file include/linux/ddcci.h
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/a7f7xfp9wyghf44yv6l6fv9dfw492hd3-bash-5.2-p15/bin/bash O=\$\(buildRoot\) CC=/nix/store/x7n44lfys59k5ajj9w1fkxw5391cnn5v-gcc-wrapper-12.3.0/bin/cc HOSTCC=/nix/store/x7n44lfys59k5ajj9w1fkxw5391cnn5v-gcc-wrappe>
make -C "ddcci"
make[1]: Entering directory '/build/source/ddcci'
make -C "/nix/store/gmjjd5x694gm6avwni04l7dhd6xx7ddy-linux-6.4.1-dev/lib/modules/6.4.1-xanmod1/build" M=/build/source/ddcci modules
  CC [M]  /build/source/ddcci/ddcci.o
/build/source/ddcci/ddcci.c:43:34: error: macro "DEFINE_SEMAPHORE" requires 2 arguments, but only 1 given
   43 | static DEFINE_SEMAPHORE(core_lock);
      |                                  ^
In file included from /nix/store/gmjjd5x694gm6avwni04l7dhd6xx7ddy-linux-6.4.1-dev/lib/modules/6.4.1-xanmod1/source/include/linux/fs.h:25,
                 from /build/source/ddcci/ddcci.c:19:
/nix/store/gmjjd5x694gm6avwni04l7dhd6xx7ddy-linux-6.4.1-dev/lib/modules/6.4.1-xanmod1/source/include/linux/semaphore.h:34: note: macro "DEFINE_SEMAPHORE" defined here
   34 | #define DEFINE_SEMAPHORE(_name, _n)     \
      |
/build/source/ddcci/ddcci.c:43:8: error: type defaults to 'int' in declaration of 'DEFINE_SEMAPHORE' [-Werror=implicit-int]
   43 | static DEFINE_SEMAPHORE(core_lock);
      |        ^~~~~~~~~~~~~~~~
/build/source/ddcci/ddcci.c: In function 'ddcci_device_release':
/build/source/ddcci/ddcci.c:998:23: error: 'core_lock' undeclared (first use in this function); did you mean 'file_lock'?
  998 |                 down(&core_lock);
      |                       ^~~~~~~~~
      |                       file_lock
/build/source/ddcci/ddcci.c:998:23: note: each undeclared identifier is reported only once for each function it appears in
/build/source/ddcci/ddcci.c: In function 'ddcci_detect_device':
/build/source/ddcci/ddcci.c:1584:15: error: 'core_lock' undeclared (first use in this function); did you mean 'file_lock'?
 1584 |         down(&core_lock);
      |               ^~~~~~~~~
      |               file_lock
/build/source/ddcci/ddcci.c: At top level:
/build/source/ddcci/ddcci.c:43:8: warning: 'DEFINE_SEMAPHORE' defined but not used [-Wunused-variable]
   43 | static DEFINE_SEMAPHORE(core_lock);
      |        ^~~~~~~~~~~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/gmjjd5x694gm6avwni04l7dhd6xx7ddy-linux-6.4.1-dev/lib/modules/6.4.1-xanmod1/source/scripts/Makefile.build:252: /build/source/ddcci/ddcci.o] Error 1
make[2]: *** [/nix/store/gmjjd5x694gm6avwni04l7dhd6xx7ddy-linux-6.4.1-dev/lib/modules/6.4.1-xanmod1/source/Makefile:2181: /build/source/ddcci] Error 2
make[1]: *** [Makefile:38: ddcci.ko] Error 2
make[1]: Leaving directory '/build/source/ddcci'
make: *** [Makefile:28: ddcci] Error 2
```

### Additional context

Built from [config](https://github.com/Mikilio/dotfiles) in [file](https://github.com/Mikilio/dotfiles/blob/main/hosts/homestation/default.nix)

### Notify maintainers

I apologize but there is no maintainer listed so I notify the last few contributors:

@erdnaxe @ElvishJerricco @sweenu 

### Metadata

```console
 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230722.12303c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/gxw5rlp29swdpgz26vhaqzy21b9pxrim-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245395
