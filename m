From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Can=E2=80=99t_install_VirtualBox_on_NixOS_20.09?=
Date: Mon, 14 Sep 2020 20:37:45 +0000
Message-ID: <97999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97999
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s failing due to some errors in C code. As I can see in the log it’s the VirtualBox kernel module which cannot be built.

My config: https://github.com/unclechu/nixos-config/tree/964b248d8a6ee074ddab13d3bdfbb7b2aa666929

You can see in the `configuration.nix` I commented these lines in order to make it build:

```nix
    # virtualbox.host = {
    #   enable = true;
    #   headless = false;
    # };
```

```
λ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-20.09
```

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0w2laiwk9kcg83i74yicfpwq8pr1jz6c-system-units.drv
  /nix/store/ls7iailz8rhxhc1jhnk7ix8szli93rix-virtualbox-modules-6.1.10-5.8.8.drv
  /nix/store/pd9673i2gcwzr4yabn63f5sk742fcds7-linux-5.8.8-modules.drv
  /nix/store/5sc4x8d1352x8ys08kv8pypk2m8psa2q-linux-5.8.8-modules-shrunk.drv
  /nix/store/47yfcmjd8cglkism969r7x0ha41nn9vx-stage-1-init.sh.drv
  /nix/store/5vqhxpm9jlab28q3g9mbyqzd5q9mm2q3-initrd-linux-5.8.8.drv
  /nix/store/p1c0r133ycvnb8np5l4mkjlx09llw452-kernel-modules.drv
  /nix/store/wr5q2z3nhmij57c66h2l253p62ws7vza-user-units.drv
  /nix/store/v72cp1lwpyq5jni75l8p9yxmlrmk3zpv-etc.drv
  /nix/store/spk24ymxw7yw1593v4xywags0xkpvh5y-nixos-system-rw-wenzel-nixos-laptop-20.09alpha235.e0508c81809.drv
building '/nix/store/0w2laiwk9kcg83i74yicfpwq8pr1jz6c-system-units.drv'...
building '/nix/store/wr5q2z3nhmij57c66h2l253p62ws7vza-user-units.drv'...
building '/nix/store/ls7iailz8rhxhc1jhnk7ix8szli93rix-virtualbox-modules-6.1.10-5.8.8.drv'...
unpacking sources
unpacking source archive /nix/store/nrkq90hx1bi5v464kll10pgap1bjspkk-virtualbox-6.1.10-modsrc
source root is virtualbox-6.1.10-modsrc
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/6ffp6xbr6j2ryqw2dafbbvv55ggq16iv-bash-4.4-p23/bin/bash INSTALL_MOD_PATH=\$\(out\)
=== Building 'vboxdrv' module ===
make[1]: Entering directory '/build/virtualbox-6.1.10-modsrc/vboxdrv'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/build M=/build/virtualbox-6.1.10-modsrc/vboxdrv SRCROOT=/build/virtualbox-6.1.10-modsrc/vboxdrv -j8 modules
make[2]: Entering directory '/build/virtualbox-6.1.10-modsrc/vboxdrv'
make[2]: warning: -j8 forced in submake: resetting jobserver mode.
building '/nix/store/v72cp1lwpyq5jni75l8p9yxmlrmk3zpv-etc.drv'...
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrvGip.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrvSem.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrvTracer.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/SUPLibAll.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/alloc-r0drv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/initterm-r0drv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/memobj-r0drv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/mpnotification-r0drv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/powernotification-r0drv.o
  CC [M]  /build/virtualbox-6.1.10-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.o
In file included from /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/include/asm-generic/percpu.h:7,
                 from /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/arch/x86/include/asm/percpu.h:556,
                 from /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/arch/x86/include/asm/preempt.h:6,
                 from /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/include/linux/preempt.h:78,
                 from /nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/include/linux/spinlock.h:51,
                 from /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/../SUPDrvInternal.h:79,
                 from /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:32:
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c: In function 'supdrvOSChangeCR4':
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:760:38: error: 'cpu_tlbstate' undeclared (first use in this function); did you mean 'cpuhp_state'?
  760 |     RTCCUINTREG uOld = this_cpu_read(cpu_tlbstate.cr4);
      |                                      ^~~~~~~~~~~~
/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/include/linux/percpu-defs.h:318:9: note: in definition of macro '__pcpu_size_call_return'
  318 |  typeof(variable) pscr_ret__;     \
      |         ^~~~~~~~
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:760:24: note: in expansion of macro 'this_cpu_read'
  760 |     RTCCUINTREG uOld = this_cpu_read(cpu_tlbstate.cr4);
      |                        ^~~~~~~~~~~~~
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:760:38: note: each undeclared identifier is reported only once for each function it appears in
  760 |     RTCCUINTREG uOld = this_cpu_read(cpu_tlbstate.cr4);
      |                                      ^~~~~~~~~~~~
/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/include/linux/percpu-defs.h:318:9: note: in definition of macro '__pcpu_size_call_return'
  318 |  typeof(variable) pscr_ret__;     \
      |         ^~~~~~~~
/build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.c:760:24: note: in expansion of macro 'this_cpu_read'
  760 |     RTCCUINTREG uOld = this_cpu_read(cpu_tlbstate.cr4);
      |                        ^~~~~~~~~~~~~
make[4]: *** [/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/scripts/Makefile.build:281: /build/virtualbox-6.1.10-modsrc/vboxdrv/linux/SUPDrv-linux.o] Error 1
make[4]: *** Waiting for unfinished jobs....
/build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrvTracer.o: warning: objtool: .text+0x7: indirect jump found in RETPOLINE build
/build/virtualbox-6.1.10-modsrc/vboxdrv/SUPDrvTracer.o: warning: objtool: supdrvTracerProbeFireStub() is missing an ELF size annotation
make[3]: *** [/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/Makefile:1756: /build/virtualbox-6.1.10-modsrc/vboxdrv] Error 2
make[2]: *** [/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/source/Makefile:185: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/pid9gy4ls1p65klbfvjmaj552yjf4385-linux-5.8.8-dev/lib/modules/5.8.8/build'
make[1]: *** [/build/virtualbox-6.1.10-modsrc/vboxdrv/Makefile-footer.gmk:114: vboxdrv] Error 2
make[1]: Leaving directory '/build/virtualbox-6.1.10-modsrc/vboxdrv'
make: *** [Makefile:58: vboxdrv] Error 2
builder for '/nix/store/ls7iailz8rhxhc1jhnk7ix8szli93rix-virtualbox-modules-6.1.10-5.8.8.drv' failed with exit code 2
cannot build derivation '/nix/store/p1c0r133ycvnb8np5l4mkjlx09llw452-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pd9673i2gcwzr4yabn63f5sk742fcds7-linux-5.8.8-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/spk24ymxw7yw1593v4xywags0xkpvh5y-nixos-system-rw-wenzel-nixos-laptop-20.09alpha235.e0508c81809.drv': 1 dependencies couldn't be built
error: build of '/nix/store/spk24ymxw7yw1593v4xywags0xkpvh5y-nixos-system-rw-wenzel-nixos-laptop-20.09alpha235.e0508c81809.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97999
