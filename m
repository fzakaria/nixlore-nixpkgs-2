From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: fix zink by patching RPATH so it finds libvulkan.so
Date: Wed, 05 Apr 2023 19:13:43 +0000
Message-ID: <224857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224857
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Currently zink can't find libvulkan.so, so it won't work when you try to use it, you can verify that using strace, patching RPATH fixes this.

Closes #187791

Test that Zink works now by applying the following NixOS config:
```
{ pkgs, ... }: {
  nixpkgs.overlays = [(final: prev: {
    mesa-fix = let
      nixpkgs-fix = builtins.fetchTarball {
        url = "https://github.com/nixos/nixpkgs/tarball/19be5ac0119740b050ddcfd8608691ebf65abf9e";
        sha256 = "0z38lf6gq8ciq5nlw9ziryi9j9klhwzz2xims10pgcwllbn3acw7";
      };
    in (import nixpkgs-fix { inherit (pkgs) system; }).mesa;
  } )];
  hardware.opengl = {
    package = pkgs.mesa-fix.drivers;
    package32 = pkgs.pkgsi686Linux.mesa-fix.drivers;
  };
}
```
And verifying the result:
```
$ MESA_LOADER_DRIVER_OVERRIDE=zink glxinfo | grep zink 
    Device: zink (Intel(R) UHD Graphics 630 (CFL GT2)) (0x3e9b)
OpenGL renderer string: zink (Intel(R) UHD Graphics 630 (CFL GT2))

$ MESA_LOADER_DRIVER_OVERRIDE=zink es2_info | grep zink
GL_RENDERER: zink (Intel(R) UHD Graphics 630 (CFL GT2))

$ MESA_LOADER_DRIVER_OVERRIDE=zink glxgears            
Running synchronized to the vertical refresh.  The framerate should be
approximately the same as the monitor refresh rate.
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/224857
base-commit: 4253816bc72f74613aaf7a943cfb93e989d6f612
