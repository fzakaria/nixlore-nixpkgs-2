From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_latest.anbox fails to build (kallsyms_lookup_name)
Date: Tue, 23 Jun 2020 16:54:29 +0000
Message-ID: <91367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91367
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
builder for '/nix/store/2p2dfib5hhv3na6h063lv8aj0c56g8v2-anbox-modules-2019-11-15-5.7.4.drv' failed with exit code 1; last 10 log lines:
    CC [M]  /build/source/ashmem/ashmem.o
    LD [M]  /build/source/ashmem/ashmem_linux.o
    MODPOST 1 modules
  ERROR: modpost: "kallsyms_lookup_name" [/build/source/ashmem/ashmem_linux.ko] undefined!
  make[3]: *** [/nix/store/2j2iisz4aj9wik6iii3d6sbrkx0i9d8x-linux-5.7.4-dev/lib/modules/5.7.4/source/scripts/Makefile.modpost:94: __modpost] Error 1
  make[2]: *** [/nix/store/2j2iisz4aj9wik6iii3d6sbrkx0i9d8x-linux-5.7.4-dev/lib/modules/5.7.4/source/Makefile:1642: modules] Error 2
  make[1]: *** [/nix/store/2j2iisz4aj9wik6iii3d6sbrkx0i9d8x-linux-5.7.4-dev/lib/modules/5.7.4/source/Makefile:180: sub-make] Error 2
  make[1]: Leaving directory '/nix/store/2j2iisz4aj9wik6iii3d6sbrkx0i9d8x-linux-5.7.4-dev/lib/modules/5.7.4/build'
  make: *** [Makefile:12: all] Error 2
```

**To Reproduce**
Steps to reproduce the behavior:
1. Use anbox-modules
2. Build
3. Observe failure

**Expected behavior**
Build success

**Screenshots**
N/A

**Additional context**
Relevant issue and workaround: https://github.com/anbox/anbox-modules/issues/49#issuecomment-643728906
It may suffice to enable the following config options:
```
CONFIG_ASHMEM=y
CONFIG_ANDROID=y
CONFIG_ANDROID_BINDER_IPC=y
CONFIG_ANDROID_BINDERFS=y
CONFIG_ANDROID_BINDER_DEVICES="binder,hwbinder,vndbinder"
```

**Notify maintainers**
@bendlas (last relevant modify)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09.20200622.2eb501d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200604_f85606c`
 - channels(root): `""`
 - channels(bao): `""`
 - nixpkgs: `/nix/store/bl6was30xc5scvk197hgbbp80igapjkw-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linuxPackages_latest.anbox
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91367
