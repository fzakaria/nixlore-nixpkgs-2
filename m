From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_zen.ddcci-driver_6.1.3-0.4.2 fails to build
Date: Thu, 12 Jan 2023 18:32:27 +0000
Message-ID: <210408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210408
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `linuxKernel.packages.linux_zen.ddcci-driver`

### Build log
```
building '/nix/store/pcmvhp8j00b7cjfx76708wg7w4acjviw-ddcci-driver-6.1.3-0.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/jrv2whqlhxxw10gm9d8w787ck7pfck61-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash O=\$\(buildRoot\) CC=/nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/cc HOSTCC=/nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/cc HOSTLD=/nix/store/62
fb427ncxaaksa2k59rhbilfg68v20x-binutils-wrapper-2.39/bin/ld ARCH=x86_64 KDIR=/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/build KVER=6.1.3-zen1 KERNEL_MODLIB=\$\(out\)/lib/modules/6.1.3-zen1 INCLUDEDIR=\$\(out\)/include
make -C "ddcci"
make[1]: Entering directory '/build/source/ddcci'
make -C "/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/build" M=/build/source/ddcci modules
make[2]: Entering directory '/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/build'
  CC [M]  /build/source/ddcci/ddcci.o
/build/source/ddcci/ddcci.c:1809:27: error: initialization of 'void (*)(struct i2c_client *)' from incompatible pointer type 'int (*)(struct i2c_client *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-poi
nter-types8;;]
 1809 |         .remove         = ddcci_remove,
      |                           ^~~~~~~~~~~~
/build/source/ddcci/ddcci.c:1809:27: note: (near initialization for 'ddcci_driver.remove')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/source/scripts/Makefile.build:250: /build/source/ddcci/ddcci.o] Error 1
make[2]: *** [/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/source/Makefile:1990: /build/source/ddcci] Error 2
make[2]: Leaving directory '/nix/store/nmjdxpbwy3jawa9h9kfzw51z31kch7ai-linux-6.1.3-dev/lib/modules/6.1.3-zen1/build'
make[1]: *** [Makefile:38: ddcci.ko] Error 2
make[1]: Leaving directory '/build/source/ddcci'
make: *** [Makefile:28: ddcci] Error 2
error: builder for '/nix/store/pcmvhp8j00b7cjfx76708wg7w4acjviw-ddcci-driver-6.1.3-0.4.2.drv' failed with exit code 2
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre441223.35f1f865c03`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-22.11, nixos-unstable, nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210408
