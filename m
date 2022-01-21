From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Fri, 21 Jan 2022 08:10:22 +0000
Message-ID: <156027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`python3Packages.tensorflow-probability` was outdated and marked as broken because of an unpackaged dependency (`python3Packages.dm-tree`). `dm-tree` is now packaged (#152971), so I updated `tensorflow-probability` to the most current version.
Several `python3Packages` depend on `tensorflow-probability`, namely `dm-sonnet`, `arviz`, and `pymc3` and fixing `tensorflow-probability` thus potentially "unbreaks" them. Turns out that
- `arviz` tests require an older version of `tensorflow-probability`,
- `pymc3` now is broken for a different reason (missing dependencies),
- `dm-sonnet` is broken for a different reason (requires an older `tensorflow` version than the one currently packaged).

So I disabled the `arviz` tests requiring `tensorflow-probability` and marked `pymc3` and `dm-sonnet` as broken.
Furthermore, `tensorflow-tensorboard` is a dependency of `tensorflow-probability`, but is currently incompatible with Python 3.10. I thus disabled  `tensorflow-tensorboard` for Python 3.10.
I also took the liberty to add the `numba`-related tests to the list of tests run for `arviz`.

Finally, unfortunately `tensorflow-probability` is maintainerless. I would love to get engaged and maintain it, but I feel I don't have the necessary Nix skills quite yet to do / review more difficult changes , especially with regards to the Bazel tooling or the hacking likely required to run the unit tests.

This is my first PR here, so please let me know in case I am breaking any protocols or how to improve / do better next time.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156027
base-commit: 98ef7cd50903d291e3c494bdf30cb9980fe18c18
