From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 11:47:09 +0000
Message-ID: <224986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

"Regression" introduced in https://github.com/NixOS/nixpkgs/pull/178440, I forgot to test `cudaPackages_12`
Error reported in the comment: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1498385913

I had to do something ugly about the qt dependencies, because NVidia builds against an out-of-date libtiff which we haven't got. Once we have a proper solution to https://github.com/NixOS/nixpkgs/issues/224646 we can remove that hack from the `installPhase`. Obviously, we need to verify if we this work at runtime as well.

For more context: this errors shows that `cudaPackages_12.cudatoolkit` and `cudaPackages_11_8.cudatoolkit` have technically always been "broken", since they shipped executables and/or libraries that weren't properly patchelf-ed. What https://github.com/NixOS/nixpkgs/issues/224646 changes is that this kind of omissions cannot go unnoticed

The legacy `cudaPackages.cudatoolkit` getting uglier is also "OK": one more reason to migrate to the redist `cudaPackages.{cuda_,lib}*`

CC @aaronmondal CC @NixOS/cuda-maintainers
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224986
base-commit: 8dc2bb7163bf6115582c1332465e3c1a4b8b9114
