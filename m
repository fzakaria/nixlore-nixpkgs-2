From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sat, 25 Dec 2021 16:46:03 +0000
Message-ID: <94032.c1001043959@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001043959
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the crash. The project selection was shown, but when i create a new project it hangs and i see the crash in logs.

```
==========[CRASH DUMP]==========
#TIME Sat Dec 25 17:25:12 2021 - Uptime 00:00:11 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v17.4.1.0004 (Linux/Clang x86_64)
#BMD_ARCHITECTURE x86_64
#BMD_BUILD_UUID 254c9474-fc7e-4bd1-8cc2-2eda11ec6601
#BMD_GIT_COMMIT 89abac8875e8bcbb2c29a852b2599b31b4ec544f
#BMD_UTIL_VERSION 17.4.1.0004
#OS Linux

/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x410aea9]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve() [0x410a30b]
/usr/lib/libpthread.so.0(+0x12ef0) [0x7ff77c642ef0]
/usr/lib/libGLX.so.0(+0xa435) [0x7ff754c47435]
/usr/lib/libGLX.so.0(glXQueryExtensionsString+0x12) [0x7ff754c406b2]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xe24c5f) [0x7ff7261adc5f]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion9GLTools3D4InitEPNS_9FusionDocE+0x10d) [0x7ff7261c6c6d]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xac90ae) [0x7ff725e520ae]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion3Job3RunEiRNS_7TagListE+0x15d) [0x7ff725f5d8ad]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion10JobManager6DoWorkEbb+0x189) [0x7ff725f5cc89]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xbd3999) [0x7ff725f5c999]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/../libs/Fusion/fusionscript.so(+0x1c6650) [0x7ff77a622650]
/nix/store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/../libs/Fusion/fusionscript.so(+0x1f10b5) [0x7ff77a64d0b5]
/usr/lib/libpthread.so.0(+0x8d3e) [0x7ff77c638d3e]
/usr/lib/libc.so.6(clone+0x3f) [0x7ff760bab43f]
Signal Number = 11

================================
```

Here is the full [ResolveDebug.txt](https://github.com/NixOS/nixpkgs/files/7776048/ResolveDebug.txt)

Maybe this is relevant?

> qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: linuxfb, minimal, offscreen, xcb.


I added `xorg.libxcb` to the chroot and now the program opens. I updated the PR. Please test if it works.

![Screenshot from 2021-12-25 18-19-06](https://user-images.githubusercontent.com/91113/147390219-d7e0b4f8-941a-4ec8-a377-fc586e27abbd.png)
