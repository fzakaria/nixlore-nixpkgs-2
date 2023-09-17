From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Sun, 17 Sep 2023 17:38:59 +0000
Message-ID: <255715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Closes https://github.com/NixOS/nixpkgs/issues/247103

This PR adds 1 main package: `lanraragi`
it also adds 20 `perl` packages
there is also a `nixos` module which sets up a `systemd` service for LANraragi and another for the redis server being used.

### Notes

---

To run the package standalone (without the `nixos` module) you'll need to create `lrr.conf`, which may be copied from the GitHub repo.

With the `nixos` module, I initialize `lrr.conf` with `cat` in preparation for being able to securely set the Redis password in the future.

I have not yet made many `nixos` modules, so I am not sure if this is correct.

---

### Explaining the patches

#### `pkgs/development/perl-modules/Alien-FFI-dont-download.patch`
this is so that it doesn't try to download `libffi` from GitHub
#### `pkgs/development/perl-modules/ArchiveLibarchive-set-findlib-path.patch`
`FFI::CheckLib`'s `find_lib_or_die` can either take an `Alien` or a `libpath`.
Originally `Archive::Libarchive` used an `Alien`, but that was too much of a hassle, so I instead specified the `libpath`, which also works. The patch also removes a version dependeny (`FFI:CheckLib` had a breaking change when specifying an `Alien`, but it doesn't matter if we use `libpath`)

#### `pkgs/by-name/la/lanraragi/fix-paths.patch`
LANraragi has a lot of absolute and relative path choices that are not acceptable in `/nix/store`.
There are some things (themes, error images, etc.) that should be relative to the install directory, but aren't.
There are other things (logs, temps) that should be relative to the working directory, but aren't.
Some of these could have been overwritten with env-vars, such as `LRR_TEMP_DIRECTORY`, but I believe it's better to have a working default without env-vars.

#### `pkgs/by-name/la/lanraragi/install.patch`
Originally, the install-script would check whether dependencies are installed, then it runs `npm install` and then copies the used assets. I removed the non-perl dependency checks (some were broken), and the `npm install` part. The script still checks whether we have all the perl dependencies with `App::cpanminus`.
This patch also lowers the `URI` minimum version, as `URI` has **A LOT** of packages depending on it, and updating it would be crazy in this PR.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255715
base-commit: a87dad1204340e3d7a1f6b04f539246e76257fc6
