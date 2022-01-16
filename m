From: "ZenithalHourlyRate" <ZenithalHourlyRate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] command-not-found: add interactive option for auto run
Date: Sun, 16 Jan 2022 00:16:21 +0000
Message-ID: <155162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155162
X-GitHub-Login: ZenithalHourlyRate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In the case of `$len == 1`, for example, it is annoying if you mistakenly type `sl` and `command-not-found` automatically runs `sl` for you (not true here as `python39Packages.softlayer` also provides `sl`).

It is also not safe: it is obvious that `NIX_AUTO_RUN` should be used with care, but we can mistakenly run some harmful commands.

Enter the `NIX_AUTO_RUN_INTERACTIVE`. It asks for confirmation whenever it wants to run a command from a package you have not installed.

Relation with #155158: when `$len > 1`, confirmation has already been done when you select one package.

I think auto run with confirmation can be an opt-out if one enables command-not-found (better user experience maybe?), whereas originally auto run without confirmation can only be opt-in and should be used with care, also it is not documented nor added to option. This needs more discussion.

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155162
base-commit: c2ab1f2380063a923c34ddc344a23dcd87ba939a
