From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] blender: fix dependencies
Date: Tue, 05 Apr 2022 01:32:06 +0000
Message-ID: <167259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167259
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When assessing the state of cuda-enabled packages, we also want to ensure that `blender` builds successfully.
Blender has been rejecting to build: https://github.com/NixOS/nixpkgs/issues/167068
...with a [failing dependency](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F6q4a99a0ww0vzll8q6212xzrsbipp76z-opensubdiv-3.4.4.drv/log?via-job=930fc1c2-1577-48e1-b532-c9252621fe60): `opensubdiv`.

The problems were:
- [x] `opensubdiv` failing to find CLEW in configurePhase
- [x] `opensubdiv` building cuda extensions with `arch=compute_30`, that has been removed in cuda 11 (which we want to make the [default](https://github.com/NixOS/nixpkgs/pull/167250#issuecomment-1088139725))

###### Description of changes

- Added CLEW package
  - I haven't tested OpenCL support and I'm not particularly familiar with it
  - I noticed that `blender` patches CLEW to look for absolute paths when searching for OpenCL:

    https://github.com/NixOS/nixpkgs/blob/4561be306455a4ed12c5c66408816298d14eb8f9/pkgs/applications/misc/blender/default.nix#L90

  Should I do the same for `clew`-the-package? What should I do for the other platforms?
  CC @abbradar (I understand you authored the linked code?) @veprbl @cillianderoiste
- `opensubdiv`: Replaced `compute_30` with `compute_80`
  - it would be still built with multiple gencodes, would it? CC @NixOS/cuda-maintainers
  - I'll test blender tomorrow

###### Things done

- Built on platform(s)
  - [x] x86_64-linux: https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/175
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167259
base-commit: 4561be306455a4ed12c5c66408816298d14eb8f9
