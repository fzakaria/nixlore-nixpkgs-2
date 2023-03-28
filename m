From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evdi broken with linux 6.0
Date: Tue, 28 Mar 2023 16:50:40 +0000
Message-ID: <200414.c1487276255@nixpkgs.nixlore.dev>
In-Reply-To: <200414@nixpkgs.nixlore.dev>
References: <200414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200414#issuecomment-1487276255
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having issues building from their source via that overlay now with support for 6.2.x 

```
clang-14: error: no such file or directory: 'include/drm'
```

the un-overlayed has `unsigned` errors

```
make[2]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/Makefile:2021: /build/source/module] Error 2
make[1]: *** [Makefile:86: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
...skipping...
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3rmcn95069szq9gn9dzzmmavc1z4nrpz-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
...skipping...
                unsigned long len)
                              ^
make[3]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/scripts/Makefile.build:252: /build/source/module/evdi_fb.o] Error 1
make[3]: *** Waiting for unfinished jobs....
861 warnings generated.
867 warnings generated.
908 warnings generated.
make[2]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/Makefile:2021: /build/source/module] Error 2
make[1]: *** [Makefile:86: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
...skipping...
                unsigned long len)
                              ^
make[3]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/scripts/Makefile.build:252: /build/source/module/evdi_fb.o] Error 1
make[3]: *** Waiting for unfinished jobs....
861 warnings generated.
867 warnings generated.
908 warnings generated.
make[2]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/Makefile:2021: /build/source/module] Error 2
make[1]: *** [Makefile:86: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
...skipping...
                unsigned long len)
                              ^
make[3]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/scripts/Makefile.build:252: /build/source/module/evdi_fb.o] Error 1
make[3]: *** Waiting for unfinished jobs....
861 warnings generated.
867 warnings generated.
908 warnings generated.
make[2]: *** [/nix/store/ib0lgpgdyxnzc5wqi90h0k5gw0r1abn1-linux-6.2.8-dev/lib/modules/6.2.8/source/Makefile:2021: /build/source/module] Error 2
make[1]: *** [Makefile:86: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
```
