From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sat, 04 Dec 2021 23:03:29 +0000
Message-ID: <94032.c986106149@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-986106149
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package @tfmoraes shared seems to work well with Davinci opening and displaying the project select screen, however it crashes soon after that with the following appearing in `~/.local/share/DaVinciResolve/crash_archive.txt`

```
#TIME Sat Dec  4 16:58:40 2021 - Uptime 00:00:02 (hh:mm:ss)
#PROGRAM_NAME DaVinci Resolve v17.4.1.0004 (Linux/Clang x86_64)
#BMD_ARCHITECTURE x86_64
#BMD_BUILD_UUID 254c9474-fc7e-4bd1-8cc2-2eda11ec6601
#BMD_GIT_COMMIT 89abac8875e8bcbb2c29a852b2599b31b4ec544f
#BMD_UTIL_VERSION 17.4.1.0004
#OS Linux

/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/bin/resolve() [0x410aea9]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/bin/resolve() [0x410a30b]
/usr/lib/libpthread.so.0(+0x12ef0) [0x7fc34ed37ef0]
/usr/lib/libGLX.so.0(+0xa435) [0x7fc32733c435]
/usr/lib/libGLX.so.0(glXQueryExtensionsString+0x12) [0x7fc3273356b2]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xe24c5f) [0x7fc2bd95cc5f]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion9GLTools3D4InitEPNS_9FusionDocE+0x10d) [0x7fc2bd975c6d]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xac90ae) [0x7fc2bd6010ae]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion3Job3RunEiRNS_7TagListE+0x15d) [0x7fc2bd70c8ad]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(_ZN6Fusion10JobManager6DoWorkEbb+0x189) [0x7fc2bd70bc89]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/libs/Fusion/libfusionsystem.so(+0xbd3999) [0x7fc2bd70b999]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/bin/../libs/Fusion/fusionscript.so(+0x1c6650) [0x7fc34cd17650]
/nix/store/mf3a2mnilgkmvac8jj1g84jipgjfqxaw-davinci-resolve-17.4.1/bin/../libs/Fusion/fusionscript.so(+0x1f10b5) [0x7fc34cd420b5]
/usr/lib/libpthread.so.0(+0x8d3e) [0x7fc34ed2dd3e]
/usr/lib/libc.so.6(clone+0x3f) [0x7fc3332a043f]
Signal Number = 11
```

I haven't had much luck debugging the segfault so far. Any guidance is appreciated. :slightly_smiling_face:
