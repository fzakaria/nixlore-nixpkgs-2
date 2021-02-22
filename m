From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Mon, 22 Feb 2021 20:07:30 +0000
Message-ID: <113975.c783640904@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#issuecomment-783640904
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the 6 failed packages on the current `<nixos>` channel. (By the way, it might be nice if nixpkgs-review would do this check automatically.)

Build log
```
$ nix build --keep-going -f '<nixos>' linuxPackages_5_10.nvidia_x11 linuxPackages_latest-libre.nvidia_x11 linuxPackages_latest_hardened.nvidia_x11 linuxPackages_latest_xen_dom0.nvidia_x11 linuxPackages_latest_xen_dom0_hardened.nvidia_x11 python27Packages.cupy
builder for '/nix/store/33f0w9avlavg2dbs5c899b6lf1pm6cb6-nvidia-x11-455.38-5.10.17.drv' failed with exit code 2; last 10 log lines:
    650 | }
        | ^
  cc1: some warnings being treated as errors
  make[3]: *** [/nix/store/03p3jijfyxlcjfk2hd5hs5dzqmi1142l-linux-5.10.17-dev/lib/modules/5.10.17-gnu/source/scripts/Makefile.build:279: /build/kernel/nvidia/nv-dma.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [/nix/store/03p3jijfyxlcjfk2hd5hs5dzqmi1142l-linux-5.10.17-dev/lib/modules/5.10.17-gnu/source/Makefile:1801: /build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/03p3jijfyxlcjfk2hd5hs5dzqmi1142l-linux-5.10.17-dev/lib/modules/5.10.17-gnu/build'
  make[1]: *** [Makefile:185: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/03p3jijfyxlcjfk2hd5hs5dzqmi1142l-linux-5.10.17-dev/lib/modules/5.10.17-gnu/source'
  make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/62y7hy8ghyl8m00xyp5ljnyr5fwgk80f-nvidia-x11-455.38-5.10.17.drv' failed with exit code 2; last 10 log lines:
    334 |             if (NV_ALLOW_CACHING(memory_type))
        |                ^
  /build/kernel/nvidia/nv-mmap.c:336:9: note: here
    336 |         default:
        |         ^~~~~~~
  make[2]: *** [/nix/store/lqfr71swrrnirzkdbynj2d6i1zldh28k-linux-5.10.17-dev/lib/modules/5.10.17/source/Makefile:1801: /build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/lqfr71swrrnirzkdbynj2d6i1zldh28k-linux-5.10.17-dev/lib/modules/5.10.17/build'
  make[1]: *** [Makefile:185: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/lqfr71swrrnirzkdbynj2d6i1zldh28k-linux-5.10.17-dev/lib/modules/5.10.17/source'
  make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/px4f8i3ncqx432h7hb5z4aks2m17vlik-nvidia-x11-455.38-5.10.17.drv' failed with exit code 2; last 10 log lines:
    650 | }
        | ^
  cc1: some warnings being treated as errors
  make[3]: *** [/nix/store/xjs2yd39wyiynn8xpsbdb56ss9x81zgd-linux-5.10.17-dev/lib/modules/5.10.17/source/scripts/Makefile.build:279: /build/kernel/nvidia/nv-dma.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [/nix/store/xjs2yd39wyiynn8xpsbdb56ss9x81zgd-linux-5.10.17-dev/lib/modules/5.10.17/source/Makefile:1801: /build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/xjs2yd39wyiynn8xpsbdb56ss9x81zgd-linux-5.10.17-dev/lib/modules/5.10.17/build'
  make[1]: *** [Makefile:185: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/xjs2yd39wyiynn8xpsbdb56ss9x81zgd-linux-5.10.17-dev/lib/modules/5.10.17/source'
  make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/y35yfb1r76b6s670p66fwnn54sjl1lbg-nvidia-x11-455.38-5.10.17.drv' failed with exit code 2; last 10 log lines:
    650 | }
        | ^
  cc1: some warnings being treated as errors
  make[3]: *** [/nix/store/2fl37k0r1c9jdb7yqvav17zwdd7rf4lp-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/source/scripts/Makefile.build:279: /build/kernel/nvidia/nv-dma.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [/nix/store/2fl37k0r1c9jdb7yqvav17zwdd7rf4lp-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/source/Makefile:1801: /build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/2fl37k0r1c9jdb7yqvav17zwdd7rf4lp-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/build'
  make[1]: *** [Makefile:185: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/2fl37k0r1c9jdb7yqvav17zwdd7rf4lp-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/source'
  make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/388sxcncqwmgfvlq0dpzzz6vmfyfnbcd-nvidia-x11-455.38-5.10.17.drv' failed with exit code 2; last 10 log lines:
    334 |             if (NV_ALLOW_CACHING(memory_type))
        |                ^
  /build/kernel/nvidia/nv-mmap.c:336:9: note: here
    336 |         default:
        |         ^~~~~~~
  make[2]: *** [/nix/store/8hnzbqh2kv954qd5iqwjp51agczbk802-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/source/Makefile:1801: /build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/8hnzbqh2kv954qd5iqwjp51agczbk802-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/build'
  make[1]: *** [Makefile:185: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/8hnzbqh2kv954qd5iqwjp51agczbk802-linux-5.10.17-dev/lib/modules/5.10.17-hardened1/source'
  make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/yi2kn14g9bjfvcflcjnw16dz23pn79q8-python2.7-cupy-7.7.0.drv' failed with exit code 1; last 10 log lines:
  adding 'cupy-7.7.0.dist-info/top_level.txt'
  adding 'cupy-7.7.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/cupy-7.7.0/dist /build/cupy-7.7.0
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./cupy-7.7.0-cp27-cp27mu-linux_x86_64.whl
  ERROR: Package 'cupy' requires a different Python: 2.7.18 not in '>=3.5.0'
[0 built (6 failed)]
error: build of '/nix/store/33f0w9avlavg2dbs5c899b6lf1pm6cb6-nvidia-x11-455.38-5.10.17.drv', '/nix/store/388sxcncqwmgfvlq0dpzzz6vmfyfnbcd-nvidia-x11-455.38-5.10.17.drv', '/nix/store/62y7hy8ghyl8m00xyp5ljnyr5fwgk80f-nvidia-x11-455.38-5.10.17.drv', '/nix/store/px4f8i3ncqx432h7hb5z4aks2m17vlik-nvidia-x11-455.38-5.10.17.drv', '/nix/store/y35yfb1r76b6s670p66fwnn54sjl1lbg-nvidia-x11-455.38-5.10.17.drv', '/nix/store/yi2kn14g9bjfvcflcjnw16dz23pn79q8-python2.7-cupy-7.7.0.drv' failed
```
So these are not new failures caused by this PR.

I'm not sure how else to test this change, since the problem it's fixing is sporadic. I don't see any relevant NixOS tests that I can run, either. So I guess I'll open this PR and see what people have to say.

FWIW, I've been running my desktop with this patch for a couple of days without any crashes, but even without the patch it would often take several days for a crash to occur, so it's unclear whether the patch has fixed my problem. However, several people in [the NVIDIA developer forum thread](https://forums.developer.nvidia.com/t/455-23-04-page-allocation-failure-in-kernel-module-at-random-points/155250) seem to report that this patch or a similar change has fixed their problem.
