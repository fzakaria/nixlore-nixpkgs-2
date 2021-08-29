From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 29 Aug 2021 17:59:26 +0000
Message-ID: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I think it's useful to have static builds for a few reasons : 
 - debugging
 - easily shipping standalone binaries to other linux distros
 - avoiding runtime dependencies
 - reducing startup time

###### Things done

I managed to get `pkgsStatic.libsForQt515.qtbase` build successfully.
~~But I couldn't get `pkgsStatic.libsForQt515.qtsvg` to build against it.~~ Fixed !

The goal of this is to get at least one simple Qt Gui app to build statically.

The guidelines I tried to follow for this contribution are : 
 -  to use the least amount of patches (preferring sedding and other postPatch tricks to regular patches) because I consider them as technical debt
 - to interfer the least with the non static derivations using `stdenv.hostPlatform.isStatic` conditional extensively or only adding an override in `pkgs/top-level/static.nix`

##### Changes made

 - p11-kit: using meson instead of autotools (no maintainers in the meta ?)
 - mesonShlibsToStaticHook: a preconfigure setup hook that replaces all shared_library calls to static_library calls in meson.build files
 - dbus: use autoreconfHook instead of relying on provided configure script, it's much easier to patch an M4 script rather than patching a configure script @NixOS/freedesktop 
 - libglvnd-meson: same as libglvnd but built with meson @primeos 
 - NIX_MESON_DEPENDENCY_STATIC: a patch to meson that allows to force static linking of all dependencies if this environment variable is set. It seemed easier to do it like this rather than using a preconfigure setup hook like mesonShlibsToStaticHook which would try to force the `static: true` kwarg on all dependency() function calls (probably impossible to get write with a sed, it might be possible with some tools like beautifulsoup though)
 - libselinux: had to patch the Makefile to disable shared libs building @Phreedom 
 - libudev-zero: systemd is too much work to get to build with musl-libc and qtbase really only depends on udev, so I've overriden pkgsStatic.udev to point to this "daemonless" implementation: https://github.com/illiliti/libudev-zero (used by Alpine OS) @andir  @edolstra  @flokli  @Kloenk 
 - systemdMinimal: also made systemdMinimal point to libudev-zero, this is probably not good and should be fixed by replacing every use of systemdMinimal with the use of udev when really only the latter one is needed.
 - at-spi2-atk: not sure why but G_LOG_DOMAIN isn't defined and thus the static build crashes, fixed it with NIX_CFLAGS_COMPILE setting it to an empty string. I don't know if there is a specific NIX environment variable for such C preprocessor defines. @NixOS/gnome 
 - postgresql: couldn't make it build statically, it's a C library that uses libicuuc which is a c++ library. c++ specific symbols are needed when linking against libicuuc which aren't easy to provide to gcc. I think linking with (libc++,libc++abi) or libstdc++ might fix it, help is needed there. Meanwhile, I've disabled it's static build but I think that we shouldn't merge this PR until postgresql builds.
 - gobject-introspection: had to disable the build of python bindings because they involve building shared libraries which is impossible to do with the "-static" flag enforced by the static adapter. Maybe this could be fixed by using super.stdenv or cleaning NIX_CFLAGS_COMPILE before building the bindings. But I think this would require to rebuild some stuff with -fPIC. @NixOS/gnome 
 - gtk3: since the gobject-introspection's python bindings aren't built, I had to disable introspection, @NixOS/gnome 
 - pyudev: replaced systemd dependency with udev.
 - qtbase: had to patch a few configure.json files to have it find the dependencies and link all the needed ones. I also had to make it build with clang, against libc++ and libc++abi as it seems like llvm toolchains are easier to use when building statically. This required that I also build libicuuc with the same compiler runtime libs. Finally, the postInstall and fixup phase aren't passing when building statically. This is unfortunate since debugging this requires to wait for the whole build to finish. I separated the build in two stages to temporairly work on those phases to make them work but help is needed to properly figure out what's going wrong. @NixOS/qt-kde 

 ~~And while `pkgsStatic.libsForQt515.qtbase` builds successfully, it doesn't seem to work, `pkgsStatic.libsForQt515.qtsvg` doesn't build against it. This PR shouldn't be merge until both `pkgsStatic.postgresql` and `pkgsStatic.libsForQt515.qtsvg` build successfully.~~ Fixed !

## Status
I can build a simple Qt app of mine statically !

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136107
base-commit: 717cbf8e7dcd14d97125cc1176d43c5dabc5c933
