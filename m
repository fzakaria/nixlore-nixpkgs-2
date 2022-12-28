From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 28 Dec 2022 17:05:44 +0000
Message-ID: <127902.c1366797744@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1366797744
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think you want `-add_rpath` actually. That's only for paths that use `@rpath/some/where.dylib`. I think you'll want to use `-change`.
> 
> @flurie This approach seems to make sense. Have you had a chance to move on with this?

Sorry, I switched to Linux at work and this dropped in priority for me, but I have some time to take a look at it now. 

Unfortunately, with the macport derivation merged into the generic derivation, I can't use the nuclear option of overriding with system clang anymore, because it can't find `libgccjit` in however the `autoreconfHook` is running autoconf, and switching back to `autoconf`/`automake` seems to need some sort of path override, because it wants to write to all sorts of `/usr/local/share` directories, so I can't build the derivation as needed to try this anymore. I'm also not sure if the shared libraries are the culprit, because the way the current derivation with the patches is failing is curiously deterministic. The first invocation fails with this:

```
❯ ./result/Applications/Emacs.app/Contents/MacOS/Emacs
objc[40243]: Attempt to use unknown class 0x10ebd12b0.
Fatal error 6: Aborted
Backtrace:
0   Emacs                               0x0000000104b87b40 deliver_thread_signal + 56
1   Emacs                               0x0000000104b861f8 seed_random + 0
2   libsystem_platform.dylib            0x00000001850a72a4 _sigtramp + 56
3   libsystem_kernel.dylib              0x000000018506ae54 abort_with_payload_wrapper_internal + 104
4   libsystem_kernel.dylib              0x000000018506adec abort_with_payload_wrapper_internal + 0
5   libobjc.A.dylib                     0x0000000184d393d8 _ZL12_objc_fatalvyyPKcPc + 128
6   libobjc.A.dylib                     0x0000000184d39358 _ZL12_objc_fatalvyyPKcPc + 0
7   libobjc.A.dylib                     0x0000000184d0e160 lookUpImpOrForward + 784
8   libobjc.A.dylib                     0x0000000184d0db64 _objc_msgSend_uncached + 68
9   libobjc.A.dylib                     0x0000000184d14168 _ZN19AutoreleasePoolPage12releaseUntilEPP11objnded from macro '__deprecated_msg'                                                                   c_object + 196
10  libobjc.A.dylib                     0x0000000184d10870 objc_autoreleasePoolPop + 256
11  Emacs                               0x0000000104cbd638 mac_gui_loop + 100
12  Emacs                               0x0000000104cbd55c main + 1136
13  dyld                                0x0000000184d4fe50 start + 2544
[2]    40243 abort      ./result/Applications/Emacs.app/Contents/MacOS/Emacs
```

The second invocation segfaults during window instantiation.

The third invocation fails the same as the first.

The fourth invocation manages to stick around for a while, and it only segfaults when I do specific things, usually file access related. Then the cycle repeats.

 If someone has a suggestion for getting system clang working with the existing derivation, I'd be happy to continue along the path.
