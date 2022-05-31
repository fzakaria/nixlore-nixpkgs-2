From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Tue, 31 May 2022 09:29:09 +0000
Message-ID: <175570.c1141897055@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1141897055
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enabled this option and now I got this problem
```
❯❯❯ sudo nixos-rebuild switch                                                                                                                                        ~
building Nix...
building the system configuration...
error: Package ‘vmware-modules-16.2.3-5.18’ in /nix/store/zbwqv895jmnkjazfrxwkjjmvfjynnrph-nixos/nixos/pkgs/os-specific/linux/vmware/default.nix:40 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
❯❯❯❯ sudo NIXPKGS_ALLOW_BROKEN=1 nixos-rebuild switch                                                                                                                 ~
building Nix...
building the system configuration...
these 20 derivations will be built:
  /nix/store/0yzs6drvcxm643fqg9lcv6b8fa7d4mn2-vmware-modules-16.2.3-5.18.drv
  /nix/store/sm4hv71nf6l0pr77qzyk8303kq6xk70z-system-path.drv
  /nix/store/7gfwj6gvswncg2pxqa8mzf8igzsc9fvx-set-environment.drv
  /nix/store/1kidryjwrs1dhil61yj5mw0kq4xhdycg-etc-profile.drv
  /nix/store/6p944cfwmk49wlpif669z0lypbqmirfy-dbus-1.drv
  /nix/store/m53367s9qlbvfzwkwaq4xcxnf9zkym4w-unit-dbus.service.drv
  /nix/store/43vhjnrjglwxbknhddxsfil54c2fmzkh-user-units.drv
  /nix/store/61k5j00s8fq0p8xzlf8srwrr9xv9ayjl-unit-systemd-fsck-.service.drv
  /nix/store/cb5cc6rm48xrwycrbwbgj4b1fk6pw7ip-unit-accounts-daemon.service.drv
  /nix/store/lamnab7h9kckpalz2n7sd1xwb6f8p1mh-unit-dbus.service.drv
  /nix/store/n7r5vp3iwlnyrc0s7dy718f0z448wss5-unit-polkit.service.drv
  /nix/store/47bfy6j33sl91rz3dbfn1acp53w19jzy-system-units.drv
  /nix/store/kd3ib169xn76dsygc448yli35i1jicgb-etc-environment.drv
  /nix/store/2fb8qvgznrh4jn9z3ahlyv6gjbks32a7-etc.drv
  /nix/store/im9b3p13fw7jdsgaivzjkl0ym644srhq-kernel-modules.drv
  /nix/store/wa6vb5nh6phgp45bkrra90qb152p9cy0-linux-5.18-modules.drv
  /nix/store/ygvlyx7lgaw03xgqki42ri07ljhnil7i-linux-5.18-modules-shrunk.drv
  /nix/store/gmkvwzp62cyis5r1hiirbh0jmz16y1d1-stage-1-init.sh.drv
  /nix/store/zj5ay28s47izdafyj13x1wvhr5hd8zj7-initrd-linux-5.18.drv
  /nix/store/6wjh7a26319klk6hk4lg298cqzyyxiba-nixos-system-sevelen-22.11pre381600.b62ada43050.drv
building '/nix/store/sm4hv71nf6l0pr77qzyk8303kq6xk70z-system-path.drv'...
building '/nix/store/0yzs6drvcxm643fqg9lcv6b8fa7d4mn2-vmware-modules-16.2.3-5.18.drv'...
unpacking sources
unpacking source archive /nix/store/r8r7x7bvapqxbld2lam345yn7746hwnh-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j64 -l64 SHELL=/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/bash
make -C vmmon-only 
make -C vmnet-only 
make[1]: Entering directory '/build/source/vmmon-only'
make[1]: Entering directory '/build/source/vmnet-only'
Using kernel build system.
Using kernel build system.
make -C /nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build/include/.. M=$PWD SRCROOT=$PWD/. \
  MODULEBUILDDIR= modules
make[2]: Entering directory '/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build'
make -C /nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build/include/.. M=$PWD SRCROOT=$PWD/. \
  MODULEBUILDDIR= modules
make[2]: Entering directory '/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build'
  CC [M]  /build/source/vmmon-only/linux/driver.o
  CC [M]  /build/source/vmmon-only/linux/driverLog.o
  CC [M]  /build/source/vmmon-only/linux/hostif.o
  CC [M]  /build/source/vmmon-only/common/apic.o
  CC [M]  /build/source/vmmon-only/common/comport.o
  CC [M]  /build/source/vmmon-only/common/cpuid.o
  CC [M]  /build/source/vmmon-only/common/crosspage.o
  CC [M]  /build/source/vmmon-only/common/memtrack.o
  CC [M]  /build/source/vmmon-only/common/moduleloop.o
  CC [M]  /build/source/vmmon-only/common/phystrack.o
  CC [M]  /build/source/vmmon-only/common/sharedAreaVmmon.o
  CC [M]  /build/source/vmmon-only/common/statVarsVmmon.o
  CC [M]  /build/source/vmmon-only/common/task.o
  CC [M]  /build/source/vmmon-only/common/vmx86.o
  CC [M]  /build/source/vmmon-only/bootstrap/bootstrap.o
  CC [M]  /build/source/vmmon-only/bootstrap/monLoader.o
  CC [M]  /build/source/vmmon-only/bootstrap/monLoaderVmmon.o
  CC [M]  /build/source/vmmon-only/bootstrap/vmmblob.o
  CC [M]  /build/source/vmnet-only/driver.o
  CC [M]  /build/source/vmnet-only/hub.o
  CC [M]  /build/source/vmnet-only/userif.o
  CC [M]  /build/source/vmnet-only/netif.o
  CC [M]  /build/source/vmnet-only/bridge.o
  CC [M]  /build/source/vmnet-only/procfs.o
  CC [M]  /build/source/vmnet-only/smac_compat.o
  CC [M]  /build/source/vmnet-only/smac.o
  CC [M]  /build/source/vmnet-only/vnetEvent.o
  CC [M]  /build/source/vmnet-only/vnetUserListener.o
/build/source/vmmon-only/linux/hostif.c: In function 'isVAReadable':
/build/source/vmmon-only/linux/hostif.c:2364:4: error: unknown type name 'mm_segment_t'
 2364 |    mm_segment_t old_fs;
      |    ^~~~~~~~~~~~
/build/source/vmmon-only/linux/hostif.c:2366:13: error: implicit declaration of function 'get_fs'; did you mean 'sget_fc'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
 2366 |    old_fs = get_fs();
      |             ^~~~~~
      |             sget_fc
/build/source/vmmon-only/linux/hostif.c:2367:4: error: implicit declaration of function 'set_fs'; did you mean 'sget_fc'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
 2367 |    set_fs(KERNEL_DS);
      |    ^~~~~~
      |    sget_fc
/build/source/vmmon-only/linux/hostif.c:2367:11: error: 'KERNEL_DS' undeclared (first use in this function); did you mean 'KERNEL_2_1'?
 2367 |    set_fs(KERNEL_DS);
      |           ^~~~~~~~~
      |           KERNEL_2_1
/build/source/vmmon-only/linux/hostif.c:2367:11: note: each undeclared identifier is reported only once for each function it appears in
cc1: all warnings being treated as errors
make[3]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/scripts/Makefile.build:288: /build/source/vmmon-only/linux/hostif.o] Error 1
make[3]: *** Waiting for unfinished jobs....
/build/source/vmnet-only/netif.c: In function 'VNetNetIfReceive':
/build/source/vmnet-only/netif.c:360:4: error: implicit declaration of function 'netif_rx_ni'; did you mean 'netif_rx'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
  360 |    netif_rx_ni(skb);
      |    ^~~~~~~~~~~
      |    netif_rx
cc1: all warnings being treated as errors
make[3]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/scripts/Makefile.build:288: /build/source/vmnet-only/netif.o] Error 1
make[3]: *** Waiting for unfinished jobs....
/build/source/vmnet-only/bridge.c: In function 'VNetBridgeReceiveFromVNet':
/build/source/vmnet-only/bridge.c:694:10: error: implicit declaration of function 'netif_rx_ni'; did you mean 'netif_rx'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
  694 |          netif_rx_ni(clone);
      |          ^~~~~~~~~~~
      |          netif_rx
cc1: all warnings being treated as errors
make[3]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/scripts/Makefile.build:288: /build/source/vmnet-only/bridge.o] Error 1
make[2]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/Makefile:1834: /build/source/vmnet-only] Error 2
make[2]: Leaving directory '/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build'
make[1]: *** [Makefile:117: vmnet.ko] Error 2
make[1]: Leaving directory '/build/source/vmnet-only'
make: *** [Makefile:21: vmnet-only] Error 2
make: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/source/Makefile:1834: /build/source/vmmon-only] Error 2
make[2]: Leaving directory '/nix/store/gkf4nhq306r54y7f9mfinmlpjppn04wc-linux-5.18-dev/lib/modules/5.18.0/build'
make[1]: *** [Makefile:117: vmmon.ko] Error 2
make[1]: Leaving directory '/build/source/vmmon-only'
make: *** [Makefile:21: vmmon-only] Error 2
error: builder for '/nix/store/0yzs6drvcxm643fqg9lcv6b8fa7d4mn2-vmware-modules-16.2.3-5.18.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/im9b3p13fw7jdsgaivzjkl0ym644srhq-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wa6vb5nh6phgp45bkrra90qb152p9cy0-linux-5.18-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6wjh7a26319klk6hk4lg298cqzyyxiba-nixos-system-sevelen-22.11pre381600.b62ada43050.drv' failed to build
```
