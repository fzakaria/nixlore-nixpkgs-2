From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Extract eglexternalplatform from egl-wayland, remove includedir from egl-wayland pkg-config
Date: Mon, 20 Mar 2023 18:30:55 +0000
Message-ID: <222235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222235
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/NixOS/nixpkgs/pull/222213#issuecomment-1476637265 :
```
-- Checking for module 'wayland-eglstream'
--   Found wayland-eglstream, version 1.1.11

...

CMake Error in src/platforms/eglstream-kms/server/CMakeLists.txt:
  Imported target "PkgConfig::WAYLAND_EGLSTREAM" includes non-existent path

    "/nix/store/ccq99g0bgd45zp625drrpf7n9l7sdpvc-egl-wayland-1.1.11-dev/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```
So

- `egl-wayland`'s `wayland-eglstream.pc` has an `includedir` variable and includes it in its `Cflags`
- `egl-wayland` doesn't actually install any headers though
- CMake sees this discrepancy, and complains about it

1. Is the `includedir` a mistake? In which case, we should remove the `includedir` & `Cflags`.
2. Is `egl-wayland` supposed to install some headers but doesn't? In which case, we should fix the install.
3. Is it trying to point at `eglexternalplatform`'s includes? In which case, we should do the same thing as 1. + revert the second half of this patching to propagate the dependency again.
https://github.com/NixOS/nixpkgs/blob/1603d11595a232205f03d46e635d919d1e1ec5b9/pkgs/development/libraries/egl-wayland/default.nix#L76-L81

---

Solving this in the widest possible way by doing what #207534 previously tried to do:
1. Extract `eglexternalplatform` from `egl-wayland`
2. Propagate `eglexternalplatform` from `egl-wayland` and keep the `Requires` as-is, in case anything actually depends on it
3. Remove any references to `egl-wayland`'s own, non-existent `includedir`

Tested by building `mir` and the bumped version of it from https://github.com/NixOS/nixpkgs/pull/222213.

###### Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222235
base-commit: 519f9d324d060d92489c666216bdb62fe11591c4
