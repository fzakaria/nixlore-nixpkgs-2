From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.8.1 -> 1.10.6; unbreak
Date: Sun, 14 May 2023 08:42:26 +0000
Message-ID: <231806.c1546843077@nixpkgs.nixlore.dev>
In-Reply-To: <231806@nixpkgs.nixlore.dev>
References: <231806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231806#issuecomment-1546843077
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.packages.linux_4_14_hardened.chipsec
- linuxKernel.packages.linux_4_14_hardened.chipsec.dist
- linuxKernel.packages.linux_4_19_hardened.chipsec
- linuxKernel.packages.linux_4_19_hardened.chipsec.dist
- linuxKernel.packages.linux_5_4_hardened.chipsec
- linuxKernel.packages.linux_5_4_hardened.chipsec.dist

  38 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_4_14.chipsec
- linuxKernel.packages.linux_4_14.chipsec.dist
- linuxKernel.packages.linux_4_19.chipsec
- linuxKernel.packages.linux_4_19.chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_10_hardened.chipsec
- linuxKernel.packages.linux_5_10_hardened.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_5_15_hardened.chipsec
- linuxKernel.packages.linux_5_15_hardened.chipsec.dist
- linuxKernel.packages.linux_5_4.chipsec
- linuxKernel.packages.linux_5_4.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_1_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_1_hardened.chipsec.dist)
- linuxKernel.packages.linux_6_2.chipsec
- linuxKernel.packages.linux_6_2.chipsec.dist
- linuxKernel.packages.linux_6_3.chipsec
- linuxKernel.packages.linux_6_3.chipsec.dist
- linuxKernel.packages.linux_latest_libre.chipsec
- linuxKernel.packages.linux_latest_libre.chipsec.dist
- linuxKernel.packages.linux_libre.chipsec
- linuxKernel.packages.linux_libre.chipsec.dist
- linuxKernel.packages.linux_lqx.chipsec
- linuxKernel.packages.linux_lqx.chipsec.dist
- linuxKernel.packages.linux_testing_bcachefs.chipsec
- linuxKernel.packages.linux_testing_bcachefs.chipsec.dist
- linuxKernel.packages.linux_xanmod.chipsec
- linuxKernel.packages.linux_xanmod.chipsec.dist
- linuxKernel.packages.linux_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_stable.chipsec)
- linuxKernel.packages.linux_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_stable.chipsec.dist)
- linuxKernel.packages.linux_zen.chipsec
- linuxKernel.packages.linux_zen.chipsec.dist

---

The build errors does not seem to be caused by chipsec:
```
[...]
creating /build/tmp.hmyVfHcevm/drivers
creating /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/WARNING.txt -> /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/AUTHORS -> /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/COPYING -> /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/Makefile -> /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/README -> /build/tmp.hmyVfHcevm/drivers/linux
creating /build/tmp.hmyVfHcevm/drivers/linux/amd64
copying drivers/linux/amd64/cpu.asm -> /build/tmp.hmyVfHcevm/drivers/linux/amd64
copying drivers/linux/chipsec_km.c -> /build/tmp.hmyVfHcevm/drivers/linux
copying drivers/linux/dkms.conf -> /build/tmp.hmyVfHcevm/drivers/linux
creating /build/tmp.hmyVfHcevm/drivers/linux/i386
copying drivers/linux/i386/cpu.asm -> /build/tmp.hmyVfHcevm/drivers/linux/i386
creating /build/tmp.hmyVfHcevm/drivers/linux/include
copying drivers/linux/include/chipsec.h -> /build/tmp.hmyVfHcevm/drivers/linux/include
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/structleak_plugin.so
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/latent_entropy_plugin.so
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/randomize_layout_plugin.so
make[4]: *** [/nix/store/i6z2d3kd5ypgj3pkipnsyvm62ycq34zf-linux-4.14.314-dev/lib/modules/4.14.314-hardened1/source/scripts/Makefile.build:330: /build/tmp.hmyVfHcevm/drivers/linux/chipsec_km.o] Error 1
make[3]: *** [/nix/store/i6z2d3kd5ypgj3pkipnsyvm62ycq34zf-linux-4.14.314-dev/lib/modules/4.14.314-hardened1/source/Makefile:1566: _module_/build/tmp.hmyVfHcevm/drivers/linux] Error 2
make[2]: *** [Makefile:153: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make: *** [Makefile:30: chipsec] Error 2
[...]
```
