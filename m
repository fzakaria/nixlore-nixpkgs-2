From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: 18.9 -> 19.0
Date: Sun, 28 Feb 2021 11:45:06 +0000
Message-ID: <105417.c787439213@nixpkgs.nixlore.dev>
In-Reply-To: <105417@nixpkgs.nixlore.dev>
References: <105417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105417#issuecomment-787439213
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry I'm late to the party...

It seems I can't compile Kodi for wayland, and I think the problem is due to some word splitting [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/kodi/default.nix#L234).

Here is the compilation log for `kodiPlainWayland`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/7ns8sjplg7sqhig0gngkl4xws1x3m224-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/share/doc/kodi -DCMAKE_INSTALL_INFODIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/vjmpgip72b5sj4b8w9rjdcpzlxypjh64-kodi-wayland-19.0 -DAPP_RENDER_SYSTEM=gl -DCORE_PLATFORM_NAME=wayland x11 -Dlibdvdcss_URL=/nix/store/sawh6jiqqwr1v22g8rjvr2n6cj44cl3r-source -Dlibdvdnav_URL=/nix/store/8ihw7i3l2xrvlzf4dznpwfl8kvvajra8-source -Dlibdvdread_URL=/nix/store/s73vsf3m7faxd7ak1zjn78fl204g6z8m-source -DGIT_VERSION=20210219 -DENABLE_EVENTCLIENTS=ON -DENABLE_INTERNAL_CROSSGUID=OFF -DENABLE_OPTICAL=ON -DLIRC_DEVICE=/run/lirc/lircd -DSWIG_EXECUTABLE=/nix/store/xlkfr9l47kcbbjv74s5ydh2h36r0f3n7-swig-3.0.12/bin/swig -DFLATBUFFERS_FLATC_EXECUTABLE=/nix/store/nnsjyrbk8whanr6c2fpi71bbrs50gnai-flatbuffers-1.12.0/bin/flatc -DPYTHON_EXECUTABLE=/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/bin/python -DWAYLANDPP_SCANNER=/nix/store/qy31rfaljr6rgwjl3jnlf20pz3jkbrls-waylandpp-0.2.8-bin/bin/wayland-scanner++ 
CMake Error: The source directory "/build/source/build/x11" does not exist.
Specify --help for usage, or press the help button on the CMake GUI.
```
No line wrapping is annoying, so here is the CMake flags what I found weird:
```
-DAPP_RENDER_SYSTEM=gl -DCORE_PLATFORM_NAME=wayland x11 -Dlibdvdcss_URL=/nix/store/...
```
