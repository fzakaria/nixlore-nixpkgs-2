From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Tue, 08 Feb 2022 01:53:22 +0000
Message-ID: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I’m working on getting DXVK and WINE to build on Darwin, but first I need MoltenVK. This derivation is currently impure. Once x86_64-darwin has updated its SDK, it should build. I’ve taken pains to structure the build phase so it _should_ build with `xcbuild`.

Since this is a library, I tested two applications. The first was CrossOver using an x86_64-darwin build of MoltenVK running under Rosetta 2 on my MBP. The other was vkQuake. Once this is merged, I’ll submit PRs to update vkQuake and the Vulkan SDK stuff to build on Darwin.

### Screenshots (Why doesn’t GitHub support WebP? ☹️)

FF XIV running under CrossOver (x86_64-darwin via Rosetta 2)

![ffxiv](https://user-images.githubusercontent.com/7413633/152902636-2fbae96d-1d84-464b-8533-c0b48d1a71fb.png)

vkQuake (aarch64-darwin)

![vkquake](https://user-images.githubusercontent.com/7413633/152902533-a4b487c2-451b-4fc4-8c7a-0b9c3def1e83.png)

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158534
base-commit: 794bc4e5a19640dbf60d78ea457bf701c0e5c08a
