From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evdi with kernel 6.2
Date: Fri, 07 Apr 2023 16:18:57 +0000
Message-ID: <225178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225178
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_6_2;
  services.xserver.videoDrivers = [ "modesetting" "displaylink" ];
}
```

### Build log

```console
$ nixos-rebuild --use-remote-sudo boot --flake .#(hostname) --builders ""
error: builder for '/nix/store/zsr6zbv0si5a047jwcs4d5ra66zqy0a2-evdi-unstable-2022-10-13.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-mapping.h:87:73: warning: unused parameter 'addr' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter8;;]
       >    87 | static inline void debug_dma_map_single(struct device *dev, const void *addr,
       >       |                                                             ~~~~~~~~~~~~^~~~
       > /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-mapping.h:88:31: warning: unused parameter 'len' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter8;;]
       >    88 |                 unsigned long len)
       >       |                 ~~~~~~~~~~~~~~^~~
       > make[2]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/Makefile:2021: /build/source/module] Error 2
       > make[1]: *** [Makefile:86: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:8: all] Error 2
       For full logs, run 'nix log /nix/store/zsr6zbv0si5a047jwcs4d5ra66zqy0a2-evdi-unstable-2022-10-13.drv'.
error: 1 dependencies of derivation '/nix/store/sgh2z007g28mchc228jz36jdjl6h7wp6-displaylink-5.6.1-59.184.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lin59kdfdzw4sych0i082qnj3nrn5c3x-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5mp16rsaid0vb6jn5jllvmmcg2md2d51-linux-6.2.9-modules.drv' failed to build
```

### Additional context

Attempting to overlay with the latest upstream `evdi` fails to build which prevents it from being a version-bump-and-tire-kick fix:

```nix
{
  boot.kernelPackages = pkgs.linuxPackages_6_2.extend (final: prev: {
    evdi = prev.evdi.overrideAttrs (_: {
      version = "unstable-2023-03-24";
      src = final.fetchFromGitHub {
        owner = "DisplayLink";
        repo = "evdi";
        rev = "85a347a0a6c97df9fd602289229ca6f738ea9924";
        sha256 = "Or4hhnFOtC8vmB4kFUHbFHn2wg/NsUMY3d2Tiea6YbY=";
      };
    });
  });
}
```

```console
$ nixos-rebuild --use-remote-sudo boot --flake .#(hostname) --builders ""
error: builder for '/nix/store/kmzh673hchpsdcd7z1flg1psjvcyk4m1-evdi-unstable-2023-03-24.drv' failed with exit code 2;
       last 10 log lines:
       > make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_cursor.o] Error 1
       > make[3]: *** Deleting file '/build/source/module/evdi_cursor.o'
       > gcc: warning: include/drm: linker input file unused because linking not done
       > gcc: error: include/drm: linker input file not found: No such file or directory
       > make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_fb.o] Error 1
       > make[3]: *** Deleting file '/build/source/module/evdi_fb.o'
       > make[2]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/Makefile:2021: /build/source/module] Error 2
       > make[1]: *** [Makefile:86: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:10: all] Error 2
       For full logs, run 'nix log /nix/store/kmzh673hchpsdcd7z1flg1psjvcyk4m1-evdi-unstable-2023-03-24.drv'.
error: 1 dependencies of derivation '/nix/store/qbgyiyjaf00ph4vk207192xg4slr0ilf-displaylink-5.6.1-59.184.drv' failed to build
error: 1 dependencies of derivation '/nix/store/if8pinhw61wqnmxjgj2r31dz5gvz08y4-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yaqwpp0fp8kqz1vp15nrwz34cggqq6df-linux-6.2.9-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pnqv8wpb537ycfl3xyqm7jfc2hpsdyi1-nixos-system-lavash-23.05.20230406.0e19daa.drv' failed to build
```

`nix log`:

```log
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/n0cy99dnzz48bj1qp61svbm6rgjip6am-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j16 SHELL=/nix/store/0hx32wk55ml88jrb1qxwg5c5yazfm6gf-bash-5.2-p15/bin/bash O=\$\(buildRoot\) CC=/nix/store/h5003wsy3qqimqvrkn3bc5mwq4hhidag-gcc-wrapper-12.2.0/bin/cc HOSTCC=/nix/store/h5003>
CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " ma>
make[1]: Entering directory '/build/source/module'
make[1]: warning: -j16 forced in submake: resetting jobserver mode.
make -C /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/build M=$PWD
  CC [M]  /build/source/module/evdi_platform_drv.o
  CC [M]  /build/source/module/evdi_platform_dev.o
  CC [M]  /build/source/module/evdi_sysfs.o
  CC [M]  /build/source/module/evdi_modeset.o
  CC [M]  /build/source/module/evdi_connector.o
  CC [M]  /build/source/module/evdi_encoder.o
  CC [M]  /build/source/module/evdi_drm_drv.o
  CC [M]  /build/source/module/evdi_fb.o
  CC [M]  /build/source/module/evdi_gem.o
  CC [M]  /build/source/module/evdi_painter.o
  CC [M]  /build/source/module/evdi_params.o
  CC [M]  /build/source/module/evdi_cursor.o
  CC [M]  /build/source/module/evdi_debug.o
  CC [M]  /build/source/module/evdi_i2c.o
  CC [M]  /build/source/module/evdi_ioc32.o
In file included from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/asm-generic/rwonce.h:26,
                 from ./arch/x86/include/generated/asm/rwonce.h:1,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/compiler.h:247,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/build_bug.h:5,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/container_of.h:5,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/list.h:5,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/module.h:12,
                 from /build/source/module/evdi_platform_drv.c:12:
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/kasan-checks.h: In function '__kasan_check_read':
In file included from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/asm-generic/rwonce.h:26,
                 from ./arch/x86/include/generated/asm/rwonce.h:1,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/compiler.h:247,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dev_printk.h:14,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/device.h:15,
                 from /build/source/module/evdi_sysfs.c:22:
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/kasan-checks.h: In function '__kasan_check_read':
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/kasan-checks.h:22:60: warning: unused parameter 'p' [-Wunused-parameter]
   22 | static inline bool __kasan_check_read(const volatile void *p, unsigned int size)
...skipping...
  304 | static inline bool sg_is_dma_bus_address(struct scatterlist *sg)
      |                                          ~~~~~~~~~~~~~~~~~~~~^~
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/scatterlist.h: In function 'sg_dma_mark_bus_address':
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/scatterlist.h:308:64: warning: unused parameter 'sg' [-Wunused-parameter]
  308 | static inline void sg_dma_mark_bus_address(struct scatterlist *sg)
      |                                            ~~~~~~~~~~~~~~~~~~~~^~
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/scatterlist.h: In function 'sg_dma_unmark_bus_address':
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/scatterlist.h:311:66: warning: unused parameter 'sg' [-Wunused-parameter]
  311 | static inline void sg_dma_unmark_bus_address(struct scatterlist *sg)
      |                                              ~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-resv.h:43,
                 from /nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/drm/drm_gem.h:38,
                 from /build/source/module/evdi_drm_drv.h:37:
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-fence.h: In function 'dma_fence_end_signalling':
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-fence.h:366:50: warning: unused parameter 'cookie' [-Wunused-parameter]
  366 | static inline void dma_fence_end_signalling(bool cookie) {}
      |                                             ~~~~~^~~~~~
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-resv.h: In function 'dma_resv_reset_max_fences':
/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/include/linux/dma-resv.h:317:63: warning: unused parameter 'obj' [-Wunused-parameter]
  317 | static inline void dma_resv_reset_max_fences(struct dma_resv *obj) {}
      |                                              ~~~~~~~~~~~~~~~~~^~~
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_platform_dev.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_platform_dev.o'
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_encoder.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_encoder.o'
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_connector.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_connector.o'
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_gem.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_gem.o'
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_cursor.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_cursor.o'
gcc: warning: include/drm: linker input file unused because linking not done
gcc: error: include/drm: linker input file not found: No such file or directory
make[3]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/scripts/Makefile.build:252: /build/source/module/evdi_fb.o] Error 1
make[3]: *** Deleting file '/build/source/module/evdi_fb.o'
make[2]: *** [/nix/store/0hs4j847gy9wgqlhs57al8qhvys918y2-linux-6.2.9-dev/lib/modules/6.2.9/source/Makefile:2021: /build/source/module] Error 2
make[1]: *** [Makefile:86: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:10: all] Error 2
lines 48457-48505/48505 (END)
```

Folks on the Matrix channel suggested it sounded like a `pkg-config` issue.

### Notify maintainers

@eyJhb 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"                                                
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.22, NixOS, 23.05 (Stoat), 23.05.20230406.0e19daa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels($USER): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225178
