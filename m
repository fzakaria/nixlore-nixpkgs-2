From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] very WIP solo5: 0.6.9 -> 0.7.0
Date: Sun, 02 Jan 2022 12:56:33 +0000
Message-ID: <153204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153204
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mainly opening this, so we don't duplicate the effort accidentally. My goal is to have `pkgsCross.{aarch64,x86_64}-solo5` in the end which just work™ for packages that support it. Specifically, the ocaml compiler in these sets could then automatically switch to `ocaml-freestanding` and we may even be able to have a proper package sets for MirageOS unikernels…

However, there are currently a few problems:

* Configuring the package set with a consistent platform config seems extremely difficult. `solo5` has chosen `{aarch64,x86_64}-solo5-none-static` as its configuration which we would translate to `{aarch64,x86_64}-solo5-none` since the link type is stored independently from the platform string for us (Alternatively `{aarch64,x86_64}-solo5-none-elf` would be more in line with our other "embedded" platforms, however autotools does not like this string at all and I am relatively sure that the embedded `config`s we pass currently work more by accident). The vendor is enough to throw binutils off and stop it from compiling (I have no clue about gcc as it's not possible to compile without a target libc atm). LLVM swallows the target, but behaves weirdly, insisting on using `gcc` for linking despite `-fuse-ld` being passed. Since solo5's toolchain is intended as a bunch of wrapper scripts around a normal linux toolchain you already have, there seems little interest from their side to upstream this into autotools, binutils, LLVM, ... which is annoying, because it means, in order to build the toolchain, we have to configure parts of it with different triples than `targetPlatform.config`.
  A related problem is that the config string is not configurable in solo5's configure script, so we'll have to patch that in eventually.
* Upstream seems to mostly have tested `build == host == target`, but supports `build == host != target` *theoretically*. The later case is more or less broken with `clang` however which is the only real option for us atm (it basically ignores that clang is multi target and will never pass `-target` to it).
* Since this is a wrapper script around a toolchain, we are faced with the choice what to wrap: the wrapped compiler (and reimplement the API / setup hooks of `cc-wrapper`) or the unwrapped compiler. The latter is the better choice in general (I think at least), but unfortunately quite tricky to implement, because everything mashed together into a single build: solo5 specific bintools, solo5 toolchain wrappers, solo5 runtime libs etc. Untangling this will probably require quite a bit of patching.

These are just a few notes and may be out of date quite quickly when I continue working on this. The current state is *quite* hacky, but sort of works: the "native" toolchain `pkgs.solo5-toolchain` works from what I can tell, the cross one `pkgsCross.aarch64-solo5` works but chokes on linking which I currently would attribute to some flags getting passed to `lld` which shouldn't, but I still need to confirm this theory.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153204
base-commit: 8480747d28e48dd3e9f5b0ec829456b3e70d3570
