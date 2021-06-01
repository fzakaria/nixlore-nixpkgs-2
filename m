From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS 20.09] virtualbox-modules-6.1.18-5.11.21 fails to build against linux-5.11.21-modules
Date: Tue, 01 Jun 2021 22:48:57 +0000
Message-ID: <125298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125298
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Can’t use VirtualBox with latest `linuxPackages` (`5.11.*`) on NixOS 20.09.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `virtualisation.virtualbox.host.enable = true`
2. Set `boot.kernelPackages = pkgs.linuxPackages_latest;`
3. Call `sudo nixos-rebuild`

**Expected behavior**

Builds successfully

**Additional context**

`nixpkgs` pin: https://releases.nixos.org/nixos/20.09/nixos-20.09.4237.38fce8ec004

The build log:
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/sxc1ld5r5rs8drviyvpyh95a19qfh1ck-virtualbox-modules-6.1.18-5.11.21.drv
  /nix/store/gd4r6j6m61xfcs9q892lz23qr1ybd9ns-linux-5.11.21-modules.drv
  /nix/store/sxx7jm1g9fpjn99prh6ywjki2xxqj0nk-linux-5.11.21-modules-shrunk.drv
  /nix/store/jqpjc3mva4nxaqklajaxc7dij68zjacs-stage-1-init.sh.drv
  /nix/store/80x2caxgdn3jrd7dg3709clz158zldbp-initrd-linux-5.11.21.drv
  /nix/store/az9pdidvs4gqvj8kd1ad6iifarc9nxkj-kernel-modules.drv
  /nix/store/fpm1vlb8syrwr11lgagiig103pslvqrf-nixos-system-**MY-HOSTNAME**-20.09.4237.38fce8ec004.drv
building '/nix/store/sxc1ld5r5rs8drviyvpyh95a19qfh1ck-virtualbox-modules-6.1.18-5.11.21.drv'...
unpacking sources
unpacking source archive /nix/store/whljg0c9yxnlil1g72fjhpg8yfpwn549-virtualbox-6.1.18-modsrc
source root is virtualbox-6.1.18-modsrc
patching sources
configuring
no configure script, doing nothing
building
build flags: -j8 -l8 SHELL=/nix/store/9ywr69qi622lrmx5nn88gk8jpmihy0dz-bash-4.4-p23/bin/bash INSTALL_MOD_PATH=\$\(out\)
=== Building 'vboxdrv' module ===
make[1]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxdrv'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build M=/build/virtualbox-6.1.18-modsrc/vboxdrv SRCROOT=/build/virtualbox-6.1.18-modsrc/vboxdrv -j8 modules
make[2]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxdrv'
make[2]: warning: -j8 forced in submake: resetting jobserver mode.
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/linux/SUPDrv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrvGip.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrvSem.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrvTracer.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/SUPLibAll.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/alloc-r0drv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/initterm-r0drv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/memobj-r0drv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/mpnotification-r0drv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/powernotification-r0drv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/assert-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/alloc-r0drv-linux.o
/build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrvTracer.o: warning: objtool: .text+0x7: indirect jump found in RETPOLINE build
/build/virtualbox-6.1.18-modsrc/vboxdrv/SUPDrvTracer.o: warning: objtool: supdrvTracerProbeFireStub() is missing an ELF size annotation
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/initterm-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/memobj-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/memuserkernel-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/mp-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/mpnotification-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/process-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/rtStrFormatKernelAddress-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/semevent-r0drv-linux.o
/build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/memuserkernel-r0drv-linux.o: warning: objtool: VBoxHost_RTR0MemKernelCopyFrom()+0x13: redundant CLD
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/semeventmulti-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/semfastmutex-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/semmutex-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/spinlock-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/thread-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/thread2-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/time-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/generic/semspinmutex-r0drv-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/alloc/alloc.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/checksum/crc32.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/checksum/ipv4.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/checksum/ipv6.o
/build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.o: warning: objtool: rtThreadCtxHooksLnxSchedOut()+0x1f: call to __x86_indirect_thunk_rax() with UACCESS enabled
/build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/threadctxhooks-r0drv-linux.o: warning: objtool: rtThreadCtxHooksLnxSchedIn()+0x29: call to __x86_indirect_thunk_rax() with UACCESS enabled
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/err/RTErrConvertFromErrno.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/err/RTErrConvertToErrno.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/err/errinfo.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/log.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/logellipsis.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/logrel.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/logrelellipsis.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/logcom.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/log/logformat.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg1Weak.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2Add.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeak.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2AddWeakV.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2Weak.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/RTAssertMsg2WeakV.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/assert.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/handletable.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/handletablectx.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/misc/thread.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrCat.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrCopy.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrCopyEx.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrCopyP.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrNCmp.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/RTStrNLen.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/stringalloc.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strformat.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strformatnum.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strformatrt.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strformattype.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strprintf.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/string/strtonum.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/table/avlpv.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/time/time.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/r0drv/linux/RTLogWriteDebugger-r0drv-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTAssertShouldPanic-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTLogWriteStdErr-stub-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTLogWriteStdOut-stub-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTLogWriteUser-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTMpGetArraySize-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTMpGetCoreCount-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTSemEventWait-2-ex-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTSemEventWaitNoResume-2-ex-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTSemEventMultiWait-2-ex-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTSemEventMultiWaitNoResume-2-ex-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/RTTimerCreate-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/errvars-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/mppresent-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/generic/uuid-generic.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/VBox/log-vbox.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/common/alloc/heapsimple.o
  LD [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/vboxdrv.o
  MODPOST /build/virtualbox-6.1.18-modsrc/vboxdrv/Module.symvers
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/vboxdrv.mod.o
  LD [M]  /build/virtualbox-6.1.18-modsrc/vboxdrv/vboxdrv.ko
make[2]: Leaving directory '/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build'
make[1]: Leaving directory '/build/virtualbox-6.1.18-modsrc/vboxdrv'

=== Building 'vboxnetflt' module ===
=== Building 'vboxnetadp' module ===
make[1]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxnetadp'
make[1]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxnetflt'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build M=/build/virtualbox-6.1.18-modsrc/vboxnetadp SRCROOT=/build/virtualbox-6.1.18-modsrc/vboxnetadp -j8 modules
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build M=/build/virtualbox-6.1.18-modsrc/vboxnetflt SRCROOT=/build/virtualbox-6.1.18-modsrc/vboxnetflt -j8 modules
make[2]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxnetadp'
make[2]: warning: -j8 forced in submake: resetting jobserver mode.
make[2]: Entering directory '/build/virtualbox-6.1.18-modsrc/vboxnetflt'
make[2]: warning: -j8 forced in submake: resetting jobserver mode.
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetadp/linux/VBoxNetAdp-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetadp/VBoxNetAdp.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetflt/VBoxNetFlt.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetflt/SUPR0IdcClient.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetflt/SUPR0IdcClientComponent.o
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/SUPR0IdcClient-linux.o
  LD [M]  /build/virtualbox-6.1.18-modsrc/vboxnetadp/vboxnetadp.o
/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/source/scripts/Makefile.modpost:111: warning: overriding recipe for target '/build/virtualbox-6.1.18-modsrc/vboxnetadp/Module.symvers'
/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/source/scripts/Makefile.modpost:102: warning: ignoring old recipe for target '/build/virtualbox-6.1.18-modsrc/vboxnetadp/Module.symvers'
make[4]: Circular /build/virtualbox-6.1.18-modsrc/vboxnetadp/Module.symvers <- /build/virtualbox-6.1.18-modsrc/vboxnetadp/Module.symvers dependency dropped.
  MODPOST /build/virtualbox-6.1.18-modsrc/vboxnetadp/Module.symvers
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltNeedsLinkState':
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1761:47: error: dereferencing pointer to incomplete type 'const struct ethtool_ops'
 1761 |     if (pDev->ethtool_ops && pDev->ethtool_ops->get_drvinfo)
      |                                               ^~
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1763:32: error: storage size of 'Info' isn't known
 1763 |         struct ethtool_drvinfo Info;
      |                                ^~~~
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1766:20: error: 'ETHTOOL_GDRVINFO' undeclared (first use in this function)
 1766 |         Info.cmd = ETHTOOL_GDRVINFO;
      |                    ^~~~~~~~~~~~~~~~
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1766:20: note: each undeclared identifier is reported only once for each function it appears in
/build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1763:32: warning: unused variable 'Info' [-Wunused-variable]
 1763 |         struct ethtool_drvinfo Info;
      |                                ^~~~
make[4]: *** [/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/source/scripts/Makefile.build:279: /build/virtualbox-6.1.18-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o] Error 1
make[3]: *** [/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/source/Makefile:1820: /build/virtualbox-6.1.18-modsrc/vboxnetflt] Error 2
make[2]: *** [/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/source/Makefile:185: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build'
make[1]: *** [/build/virtualbox-6.1.18-modsrc/vboxnetflt/Makefile-footer.gmk:117: vboxnetflt] Error 2
make[1]: Leaving directory '/build/virtualbox-6.1.18-modsrc/vboxnetflt'
make: *** [Makefile:65: vboxnetflt] Error 1
make: *** Waiting for unfinished jobs....
  CC [M]  /build/virtualbox-6.1.18-modsrc/vboxnetadp/vboxnetadp.mod.o
  LD [M]  /build/virtualbox-6.1.18-modsrc/vboxnetadp/vboxnetadp.ko
make[2]: Leaving directory '/nix/store/qp7pkxkcy09rpryr8i60avkgz6n4fxz7-linux-5.11.21-dev/lib/modules/5.11.21/build'
make[1]: Leaving directory '/build/virtualbox-6.1.18-modsrc/vboxnetadp'

builder for '/nix/store/sxc1ld5r5rs8drviyvpyh95a19qfh1ck-virtualbox-modules-6.1.18-5.11.21.drv' failed with exit code 2
cannot build derivation '/nix/store/az9pdidvs4gqvj8kd1ad6iifarc9nxkj-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gd4r6j6m61xfcs9q892lz23qr1ybd9ns-linux-5.11.21-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fpm1vlb8syrwr11lgagiig103pslvqrf-nixos-system-**MY-HOSTNAME**-20.09.4237.38fce8ec004.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fpm1vlb8syrwr11lgagiig103pslvqrf-nixos-system-**MY-HOSTNAME**-20.09.4237.38fce8ec004.drv' failed
```
**Notify maintainers**

@svanderburg

**Metadata**

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Can’t do, it does not build.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- nixos/modules/programs/virtualbox.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125298
