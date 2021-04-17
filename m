From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 20.09: evdi-v1.7.2 fails to build against linuxPackages_5_11
Date: Sat, 17 Apr 2021 23:18:04 +0000
Message-ID: <119762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119762
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`evdi` kernel module fails to build against `linuxPackages_5_11`.

**To Reproduce**
Steps to reproduce the behavior:
1. Add something that depends on `evdi` (e.g. `displaylink`, add `"displaylink"` to `services.xserver.videoDrivers` list)
2. Set `boot.kernelPackages = lib.mkForce pkgs.linuxPackages_5_11;`
3. Call `sudo nixos-rebuild switch`

**Expected behavior**
`nixos-rebuild` successfully rebuilds and kernel modules that are depending on `evdi` are working as expected.

**Additional context**
It fails to build with `linuxPackages_5_11` (which refers to `5.11.13` kernel version at the moment, and `linuxPackages_latest` is pointing to this version) but successfully builds with `linuxPackages_5_10` for me.

Here are logs chunks that have the information about the failure:
```
/build/source/module/evdi_drv.c:96:3: error: 'struct drm_driver' has no member named 'gem_free_object_unlocked'
   96 |  .gem_free_object_unlocked = evdi_gem_free_object,
      |   ^~~~~~~~~~~~~~~~~~~~~~~~
/build/source/module/evdi_drv.c:96:30: error: initialization of 'void (*)(struct drm_device *)' from incompatible pointer type 'void (*)(struct drm_gem_object *)' [-Werror=incompatible-pointer-types]
   96 |  .gem_free_object_unlocked = evdi_gem_free_object,
      |                              ^~~~~~~~~~~~~~~~~~~~
/build/source/module/evdi_drv.c:96:30: note: (near initialization for 'driver.lastclose')
/build/source/module/evdi_drv.c:100:3: error: 'struct drm_driver' has no member named 'gem_vm_ops'
  100 |  .gem_vm_ops = &evdi_gem_vm_ops,
      |   ^~~~~~~~~~
/build/source/module/evdi_drv.c:100:16: error: initialization of 'void (*)(struct drm_device *)' from incompatible pointer type 'const struct vm_operations_struct *' [-Werror=incompatible-pointer-types]
  100 |  .gem_vm_ops = &evdi_gem_vm_ops,
      |                ^
/build/source/module/evdi_drv.c:100:16: note: (near initialization for 'driver.unload')
/build/source/module/evdi_drv.c:100:16: error: initialized field overwritten [-Werror=override-init]
/build/source/module/evdi_drv.c:100:16: note: (near initialization for 'driver.unload')
/build/source/module/evdi_drv.c:114:3: error: 'struct drm_driver' has no member named 'gem_prime_export'; did you mean 'gem_prime_import'?
  114 |  .gem_prime_export = drm_gem_prime_export,
      |   ^~~~~~~~~~~~~~~~
      |   gem_prime_import
/build/source/module/evdi_drv.c:114:22: error: initialization of 'int (*)(struct drm_device *, struct drm_file *, int,  uint32_t *)' {aka 'int (*)(struct drm_device *, struct drm_file *, int,  unsigned int *)'} from incompatible pointer type 'struct dma_buf * (*)(struct drm_gem_object *, int)' [-Werror=incompatible-pointer-types]
  114 |  .gem_prime_export = drm_gem_prime_export,
      |                      ^~~~~~~~~~~~~~~~~~~~
/build/source/module/evdi_drv.c:114:22: note: (near initialization for 'driver.prime_fd_to_handle')
/build/source/module/evdi_drv.c:114:22: error: initialized field overwritten [-Werror=override-init]
/build/source/module/evdi_drv.c:114:22: note: (near initialization for 'driver.prime_fd_to_handle')
/build/source/module/evdi_drv.c:115:3: error: 'struct drm_driver' has no member named 'gem_prime_get_sg_table'; did you mean 'gem_prime_import_sg_table'?
  115 |  .gem_prime_get_sg_table = evdi_prime_get_sg_table,
      |   ^~~~~~~~~~~~~~~~~~~~~~
      |   gem_prime_import_sg_table
/build/source/module/evdi_drv.c:115:28: error: initialization of 'struct drm_gem_object * (*)(struct drm_device *, struct dma_buf *)' from incompatible pointer type 'struct sg_table * (*)(struct drm_gem_object *)' [-Werror=incompatible-pointer-types]
  115 |  .gem_prime_get_sg_table = evdi_prime_get_sg_table,
```
```
/build/source/module/evdi_drv.c:115:28: note: (near initialization for 'driver.gem_prime_import')
/build/source/module/evdi_drv.c:115:28: error: initialized field overwritten [-Werror=override-init]
/build/source/module/evdi_drv.c:115:28: note: (near initialization for 'driver.gem_prime_import')
cc1: all warnings being treated as errors
make[4]: *** [/nix/store/bqr9q4zsi01wj2h4qk0j3nbv8fkd4pbg-linux-5.11.13-dev/lib/modules/5.11.13/source/scripts/Makefile.build:279: /build/source/module/evdi_drv.o] Error 1
make[3]: *** [/nix/store/bqr9q4zsi01wj2h4qk0j3nbv8fkd4pbg-linux-5.11.13-dev/lib/modules/5.11.13/source/Makefile:1820: /build/source/module] Error 2
make[2]: *** [/nix/store/bqr9q4zsi01wj2h4qk0j3nbv8fkd4pbg-linux-5.11.13-dev/lib/modules/5.11.13/source/Makefile:185: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/bqr9q4zsi01wj2h4qk0j3nbv8fkd4pbg-linux-5.11.13-dev/lib/modules/5.11.13/build'
make[1]: *** [Makefile:77: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
```
```
builder for '/nix/store/jp6ldzag8vpxx6zl5s4j3icrhlcilvm4-evdi-v1.7.2.drv' failed with exit code 2
```
```
cannot build derivation '/nix/store/rsc3xf6zm5g635z6binjq1ls90hx03z3-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r5r3fj6j3sc91cgljrb4w7hxynkrj88r-linux-5.11.13-modules.drv': 1 dependencies couldn't be built
```
**Notify maintainers**

- @thoughtpolice (`linuxPackages_5_11.kernel`)
- @eyJhb (`linuxPackages_5_11.evdi`)
- @nshalman @abbradar @peterhoeg @eyJhb (`displaylink`)

**Metadata**
Please note that I’m using `linuxPackages_5_10` because I couldn’t build it with `linuxPackages_5_11`.
``` sh
nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 20.09.3834.c7e905b6a97 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(wenzel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

The channel pin is: https://releases.nixos.org/nixos/20.09/nixos-20.09.3834.c7e905b6a97

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- linuxPackages_5_11.kernel
- linuxPackages_5_11.evdi
- displaylink
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119762
