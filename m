From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kvmfr + zen kernel
Date: Sun, 20 Aug 2023 14:58:19 +0000
Message-ID: <250368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250368
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `boot.kernelPackages = pkgs.linuxPackages_zen;`
2. `boot.extraModulePackages = [ pkgs.linuxPackages_zen.kvmfr ];`
### Build log
```
unpacking channels...
building Nix...
building the system configuration...
these 8 derivations will be built:
  /nix/store/g4w46grvnc34incbvc2x4srf62xnzc8w-kvmfr-B6.drv
  /nix/store/v85gyw87cgq9g09dcpvy8ryg1svjf82l-linux-6.4.1-modules.drv
  /nix/store/g30mk00jw6hkxdz9nrp29vcmrapvxpjh-linux-6.4.1-modules-shrunk.drv
  /nix/store/zqkgcxmqjmsgakbm5d206is4qyx5pr6v-stage-1-init.sh.drv
  /nix/store/470lxbvhiv709b0wriffd8a57my0bf8q-initrd-linux-6.4.1.drv
  /nix/store/7dhcl35i8s9canycsz46wklnjncx72z5-boot.json.drv
  /nix/store/kzlg6v6n0wrqrh823nw1xkl4w35avv74-kernel-modules.drv
  /nix/store/6qa6jyi1g1fal6jj1rpmlkwzhq62a9a1-nixos-system-nixos-23.05.2918.4cdad15f34e6.drv
building '/nix/store/g4w46grvnc34incbvc2x4srf62xnzc8w-kvmfr-B6.drv'...
unpacking sources
unpacking source archive /nix/store/ddg1nkfg20v64c0bh8xg523r2ns1hx1m-source
source root is source/module
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/8fv91097mbh5049i9rglc73dx6kjg3qk-bash-5.2-p15/bin/bash KVER=6.4.1-zen1 KDIR=/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/build
make -C /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/build M=/build/source/module modules
  CC [M]  /build/source/module/kvmfr.o
In file included from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/linkage.h:7,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/arch/x86/include/asm/cache.h:5,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/cache.h:6,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/arch/x86/include/asm/current.h:9,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/sched.h:12,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/ratelimit.h:6,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/dev_printk.h:16,
                 from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/device.h:15,
                 from /build/source/module/kvmfr.c:24:
/build/source/module/kvmfr.c: In function 'kvmfr_module_init':
/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/export.h:27:22: error: passing argument 1 of 'class_create' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
   27 | #define THIS_MODULE (&__this_module)
      |                     ~^~~~~~~~~~~~~~~
      |                      |
      |                      struct module *
/build/source/module/kvmfr.c:542:32: note: in expansion of macro 'THIS_MODULE'
  542 |   kvmfr->pClass = class_create(THIS_MODULE, KVMFR_DEV_NAME);
      |                                ^~~~~~~~~~~
In file included from /nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/device.h:31:
/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/device/class.h:230:54: note: expected 'const char *' but argument is of type 'struct module *'
  230 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
/build/source/module/kvmfr.c:542:19: error: too many arguments to function 'class_create'
  542 |   kvmfr->pClass = class_create(THIS_MODULE, KVMFR_DEV_NAME);
      |                   ^~~~~~~~~~~~
/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/include/linux/device/class.h:230:29: note: declared here
  230 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/scripts/Makefile.build:252: /build/source/module/kvmfr.o] Error 1
make[1]: *** [/nix/store/6f2snki6mhpr9xfcadc9kbgbifpa2ajd-linux-6.4.1-dev/lib/modules/6.4.1-zen1/source/Makefile:2024: /build/source/module] Error 2
make: *** [Makefile:7: all] Error 2
error: builder for '/nix/store/g4w46grvnc34incbvc2x4srf62xnzc8w-kvmfr-B6.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/kzlg6v6n0wrqrh823nw1xkl4w35avv74-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v85gyw87cgq9g09dcpvy8ryg1svjf82l-linux-6.4.1-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6qa6jyi1g1fal6jj1rpmlkwzhq62a9a1-nixos-system-nixos-23.05.2918.4cdad15f34e6.drv' failed to build
```
### Notify maintainers

@j-brn

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.2918.4cdad15f34e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250368
