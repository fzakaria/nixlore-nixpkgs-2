From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 07 Feb 2022 16:20:33 +0000
Message-ID: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream changes:
singularity 3.8.7 -> ~[singularity-legacy](https://github.com/apptainer/singularity) 3.8.7~ / [apptainer](https://github.com/apptainer/apptainer) 1.0.3 / [singularity (singularity-ce)](https://github.com/sylabs/singularity) 3.10.4

Build process:
*   Share between different sources.
*   Fix the sed regexp to make defaultPath patch work.
*   Add bin path of `bash` to the defaultPath to provide `sh` executable.
*   Set `allowGoReference` true to allow singularity to compile plugins when building container images.
*   Build with `buildGoModule` and pass `vendorSha256` as a function argument to allow building from non-vendored source.
*   ~Set `doCheck` true.~
*   Format with `nixpkgs-fmt`.
*   Add input parameter `enableSuid` that defaults to `false`. `--with-suid` or `--without-suid` will be passed to `mconfig` according to `enableSuid` the upstream's policy to enable / disable the SUID support by default.
    This parameter will be `overwrite` to `false` in the NixOS module `programs.singularity`.
*   ~Add man page output.~

NixOS module programs.singularity:
*   Allow users to specify packages
*   Format with `nixpkgs-fmt`.

Singularity (the upstream) renamed themselves to Apptainer to distinguish themselves from a fork made by Sylabs Inc..

https://sylabs.io/2021/05/singularity-community-edition
https://apptainer.org/news/community-announcement-20211130

In this PR
*   `singularity-legacy` is from the original repo before the renaming.
*   `apptainer` is from the new repo after the renaming.
*   `singularity-ce` is from the fork of Sylabs Inc..

As `apptainer` is still at pre-released version `1.0.0-rc1` and the source and the revision of the previous `singularity` derivation is the same as that of `singularity-legacy` here,
```
singularity = singularity-legacy;
```
is chosen.

~WIP: Update the release note.~ Done.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [X] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [X] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158486
base-commit: 00bdf78a02762dae07c77ff9b29158e5149c994a
