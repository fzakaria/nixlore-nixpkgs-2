From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodi: fix cross build
Date: Mon, 06 Dec 2021 08:09:55 +0000
Message-ID: <148924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148924
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
kodi doesn't cross-compile.
```
> checking whether we are cross compiling... configure: error: in `/build/source/tools/depends/native/JsonSchemaBuilder/native':
> configure: error: cannot run C++ compiled programs.
> If you meant to cross compile, use `--host'.
> See `config.log' for more details
> make: *** [Makefile:30: native] Error 77
> make: Leaving directory '/build/source/tools/depends/native/JsonSchemaBuilder'
```
```
error: attribute 'runtimeShell' missing
```
###### Things done
Built kodi with optional features disabled. Also the dependency `lirc` would bring in `libftdi` and the default `jre_headless` would bring in `gtk3`, both having cross-compile issues as well.
```
nix build -I nixpkgs=./ --impure --expr '(
import <nixpkgs> {
  overlays = [ (self: super: { 
    lirc = null; 
    kodi = super.kodi.override {
      waylandSupport = true;
      x11Support = false;
      gbmSupport = false;
      dbusSupport = false;
      joystickSupport = false;
      nfsSupport = false;
      pulseSupport = false;
      sambaSupport = false;
      udevSupport = false;
      usbSupport = false;
      vdpauSupport = false;
      jre_headless = self.buildPackages.adoptopenjdk-jre-openj9-bin-11;
    };
  }) ]; 
} ).pkgsCross.aarch64-multiplatform.kodi'
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
       Tested by building an aarch64 sdImage containing kodi-wayland. It runs fine, though I only tested basic functionality (menus, local media)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

credits to @telent (https://github.com/telent/nixelec/blob/main/configuration.nix#L100)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148924
base-commit: 191ade08ddf51fe7ff168782da5dc3363d278f50
