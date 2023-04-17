From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: use lib.getDev
Date: Mon, 17 Apr 2023 22:12:33 +0000
Message-ID: <226724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treewide: use lib.getDev

commands run
```
rg "\blib\b" --files-with-matches $(fd --type f .nix) | xargs perl -pi -e 's@\{((?!.+get|placeholder).*?)\}(?=/include\b)@\{lib.getDev \1\}@g'

git restore pkgs/development/compilers/llvm/ # wrong 'ln -s "${lib.getDev cc.lib}/lib/clang/${release_version}/include" "$rsrc"'
git restore pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix # wrong 'CFLAGS = "-I${lib.getDev pkgs.llvmPackages.libclang.lib}/include";'
git restore pkgs/applications/science/electronics/openems/default.nix # wrong '${lib.getDev octave}/bin/mkoctfile -L${hdf5}/lib -I${hdf5}/include \'
```
then
```
fd --type f .nix | xargs perl -pi -e 's@(lib\.getDev.+)\.dev\}@\1\}@g'
```
to remove the extra '.dev'

###### Description of changes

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226724
base-commit: 2ab7d879a3adff3e49f03aa3ba4a90599936417d
