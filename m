From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chipsec: don't build kernel module in the Python module
Date: Wed, 14 Jun 2023 18:34:09 +0000
Message-ID: <237803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237803
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently chipsec kernel module is built in a `buildPythonApplication` next to the Python module.

This breaks chipsec kernel module for older kernels (4.14, 4.19 and 5.4) as the GCC version used is too recent:
```
building the linux driver
creating /build/tmp.OFX1KyNaOT/drivers
creating /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/WARNING.txt -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/dkms.conf -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/README -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/COPYING -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/Makefile -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/AUTHORS -> /build/tmp.OFX1KyNaOT/drivers/linux
copying drivers/linux/chipsec_km.c -> /build/tmp.OFX1KyNaOT/drivers/linux
creating /build/tmp.OFX1KyNaOT/drivers/linux/amd64
copying drivers/linux/amd64/cpu.asm -> /build/tmp.OFX1KyNaOT/drivers/linux/amd64
creating /build/tmp.OFX1KyNaOT/drivers/linux/i386
copying drivers/linux/i386/cpu.asm -> /build/tmp.OFX1KyNaOT/drivers/linux/i386
creating /build/tmp.OFX1KyNaOT/drivers/linux/include
copying drivers/linux/include/chipsec.h -> /build/tmp.OFX1KyNaOT/drivers/linux/include
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/stackleak_plugin.so
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/structleak_plugin.so
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/latent_entropy_plugin.so
cc1: error: incompatible gcc/plugin versions
cc1: error: failed to initialize plugin ./scripts/gcc-plugins/randomize_layout_plugin.so
make[3]: *** [/nix/store/5b9as239mlcz6d8m4v18hz59ij2lqqvq-linux-5.4.245-dev/lib/modules/5.4.245-hardened1/source/scripts/Makefile.build:262: /build/tmp.OFX1KyNaOT/drivers/linux/chipsec_km.o] Error 1
make[2]: *** [/nix/store/5b9as239mlcz6d8m4v18hz59ij2lqqvq-linux-5.4.245-dev/lib/modules/5.4.245-hardened1/source/Makefile:1746: /build/tmp.OFX1KyNaOT/drivers/linux] Error 2
make[1]: *** [/nix/store/5b9as239mlcz6d8m4v18hz59ij2lqqvq-linux-5.4.245-dev/lib/modules/5.4.245-hardened1/source/Makefile:186: sub-make] Error 2
make: *** [Makefile:30: chipsec] Error 2
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#linuxKernel.packages.linux_4_19_hardened.chipsec`
2. See error log

### Expected behavior
Chipsec module should build for older hardened kernels.

### Additional context
I believe that chipsec kernel module should be splitted into a separate derivation.

### Notify maintainers

@JohnAZoidberg 
@erdnaxe 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.20230610.d3bb401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237803
