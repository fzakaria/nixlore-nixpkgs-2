From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia failed to build for linux-5.10.11
Date: Wed, 03 Feb 2021 10:11:43 +0000
Message-ID: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Failure in building nvidia driver for latest kernel linux-5.10.11

**To Reproduce**
1.  having 'kernelPackages = pkgs.linuxPackages_latest;'
Error building

```sh
hecking for cupsDoFileRequest in -lcups... yes
  CC [M]  /build/kernel/nvidia/nv-frontend.o
  CC [M]  /build/kernel/nvidia/nv.o
  CC [M]  /build/kernel/nvidia/nv-pci.o
  CC [M]  /build/kernel/nvidia/nv-acpi.o
  CC [M]  /build/kernel/nvidia/nv-cray.o
  CC [M]  /build/kernel/nvidia/nv-dma.o
  CC [M]  /build/kernel/nvidia/nv-i2c.o
  CC [M]  /build/kernel/nvidia/nv-mmap.o
  CC [M]  /build/kernel/nvidia/nv-p2p.o
  CC [M]  /build/kernel/nvidia/nv-procfs.o
  CC [M]  /build/kernel/nvidia/nv-pat.o
  CC [M]  /build/kernel/nvidia/nv-usermap.o
  CC [M]  /build/kernel/nvidia/nv-vm.o
  CC [M]  /build/kernel/nvidia/nv-vtophys.o
  CC [M]  /build/kernel/nvidia/os-interface.o
  CC [M]  /build/kernel/nvidia/os-mlock.o
checking cups/cups.h usability... yes
checking cups/cups.h presence... yes
checking for cups/cups.h... yes
/build/kernel/nvidia/nv-dma.c: In function 'nv_dma_is_map_resource_implemented':
/build/kernel/nvidia/nv-dma.c:631:37: error: implicit declaration of function 'get_dma_ops' [-Werror=implicit-function-declaration]
  631 |     const struct dma_map_ops *ops = get_dma_ops(dma_dev->dev);
      |                                     ^~~~~~~~~~~
/build/kernel/nvidia/nv-dma.c:631:37: warning: initialization of 'const struct dma_map_ops *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
/build/kernel/nvidia/nv-dma.c:646:16: error: dereferencing pointer to incomplete type 'const struct dma_map_ops'
  646 |     return (ops->map_resource != NULL);
      |                ^~
/build/kernel/nvidia/nv-dma.c:650:1: error: control reaches end of non-void function [-Werror=return-type]
  650 | }
      | ^
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source/scripts/Makefile.build:279: /build/kernel/nvidia/nv-dma.o] Error 1
make[3]: *** Waiting for unfinished jobs....
checking for libusb_init in -lusb-1.0... yes
/build/kernel/nvidia/nv-mmap.c: In function 'nv_encode_caching':
/build/kernel/nvidia/nv-mmap.c:334:16: warning: this statement may fall through [-Wimplicit-fallthrough=]
  334 |             if (NV_ALLOW_CACHING(memory_type))
      |                ^
/build/kernel/nvidia/nv-mmap.c:336:9: note: here
  336 |         default:
      |         ^~~~~~~
checking libusb-1.0/libusb.h usability... yes
checking libusb-1.0/libusb.h presence... yes
checking for libusb-1.0/libusb.h... yes
./configure: line 17202: 0: command not found
./configure: line 17207: 0: command not found
checking for python... python
checking whether python version >= 2.2... yes
checking for python version... 3.8
checking for python platform... linux
checking for python script directory... ${prefix}/lib/python3.8/site-packages
checking for python extension module directory... ${exec_prefix}/lib/python3.8/site-packages
checking for path to Python.h... "using /nix/store/v72cj06nk69cynckz2s12rhar25k1h7v-python3-3.8.5/include/python3.8 ....  python3.8/Python.h"
checking python3.8/Python.h usability... yes
make[2]: *** [/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source/Makefile:1805: /build/kernel] Error 2
make[2]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/build'
make[1]: *** [Makefile:185: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source'
make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/9jzpm2lkp7rqjxfgbp3jc3naasadn3px-nvidia-x11-455.38-5.10.11.drv' failed with exit code 2
cannot build derivation '/nix/store/q3rmw8x0rxrrnf8bd2lfiwqgn4h9wsr6-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p7f6k8h71nq09jxp4l265qmm0fqi2964-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aic1yyh6258iq1z4ds21cd8rwdnz2jif-linux-5.10.11-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgmvkc5hi0n5cyqj99h2lrr7c0n1fr2q-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jl3w2hi7wwjlgzbj646zcgfliq20chlw-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl3w2hi7wwjlgzbj646zcgfliq20chlw-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv' failed
```

**Expected behavior**
Update to latest stable nvidia and latest kernel

**Additional context**
Perform standard update 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```sh
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2839.8230a316357 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.2936.90cec09c364, unstable-21.03pre267696.fab6fcdceb2"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111727
