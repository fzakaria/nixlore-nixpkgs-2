From: "seriousbusinessuser" <seriousbusinessuser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virtualbox-modules-7.0.6-6.3.3
Date: Sat, 20 May 2023 07:01:15 +0000
Message-ID: <232959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232959
X-GitHub-Login: seriousbusinessuser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Update to latest `nixpkgs-unstable` channel(5b1bc788f578cd83d54b48bb057d6f6703ae7725).
2. Try to install virtualbox. In my case I have `virtualisation.virtualbox.host.enable = true;` in my NixOS config file.

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/i63fs3cwjsw160vscmydd9m1kgd7vq4w-virtualbox-7.0.6-modsrc
source root is virtualbox-7.0.6-modsrc
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 SHELL=/nix/store/rhvbjmcfnkg8i2dxpzr114cp1ws7f667-bash-5.2-p15/bin/bash INSTALL_MOD_PATH=\$\(out\)
=== Building 'vboxdrv' module ===
make[1]: Entering directory '/build/virtualbox-7.0.6-modsrc/vboxdrv'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/build M=/build/virtualbox-7.0.6-modsrc/vboxdrv SRCROOT=/build/virtualbox-7.0.6-modsrc/vboxdrv -j8 modules
make[2]: Entering directory '/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/build'
make[2]: warning: -j8 forced in submake: resetting jobserver mode.
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/linux/SUPDrv-linux.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/SUPDrv.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/SUPDrvGip.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/SUPDrvSem.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/SUPDrvTracer.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/SUPLibAll.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/common/string/strformatrt.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/combined-agnostic1.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/combined-agnostic2.o
  CC [M]  /build/virtualbox-7.0.6-modsrc/vboxdrv/combined-os-specific.o
In file included from /build/virtualbox-7.0.6-modsrc/vboxdrv/combined-os-specific.c:43:
/build/virtualbox-7.0.6-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.c: In function 'rtR0MemObjNativeLockUser':
/build/virtualbox-7.0.6-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:1404:39: error: assignment of read-only member 'vm_flags'
 1404 |                 papVMAs[rc]->vm_flags |= VM_DONTCOPY | VM_LOCKED;
      |                                       ^~
/build/virtualbox-7.0.6-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.c: In function 'rtR0MemObjNativeMapUser':
/build/virtualbox-7.0.6-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:1876:35: error: assignment of read-only member 'vm_flags'
 1876 |                     vma->vm_flags |= VM_DONTEXPAND | VM_DONTDUMP;
      |                                   ^~
make[3]: *** [/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/source/scripts/Makefile.build:252: /build/virtualbox-7.0.6-modsrc/vboxdrv/combined-os-specific.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/source/Makefile:2025: /build/virtualbox-7.0.6-modsrc/vboxdrv] Error 2
make[2]: Leaving directory '/nix/store/bi8mfrqha64hilpk4mrhmgwi2w255gx8-linux-6.3.3-dev/lib/modules/6.3.3/build'
make[1]: *** [/build/virtualbox-7.0.6-modsrc/vboxdrv/Makefile-footer.gmk:133: vboxdrv] Error 2
make[1]: Leaving directory '/build/virtualbox-7.0.6-modsrc/vboxdrv'
make: *** [Makefile:78: vboxdrv] Error 2
```

Looks like it's broken on Hydra too: https://hydra.nixos.org/build/220650905.


### Notify maintainers

@svanderburg 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3, NixOS, 23.05 (Stoat), 23.05.20230519.5b1bc78`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(work): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/xwx0anyv1mdfwbyga8ypcafbynvip0zr-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232959
