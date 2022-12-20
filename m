From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 20 Dec 2022 00:35:35 +0000
Message-ID: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is my attempt to overhaul the ecosystem of chicken. It has the following advantages:

- We are capturing the entire ecosystem, not just the packages selected via `eggs.scm`. This increases the amount of packages to 542, in contrast to 36 packages before.
- No dependency on the external project `eggs2nix` anymore. The entire update script is contained in the 15 lines of `update.sh`.
- We are now producing meta.description and meta.license attributes, both will be visible via `search.nixos.org`.
- The chicken project maintains a repository of the latest source code of all chicken eggs, which is at https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git . The entire download size of this folder is 24MiB in size. We are using this as a unified source now since it seems reasonable as it is only needed during build time anyway.

This is in draft status because it still deserves a documentation update. Maybe some tests would also make sense.

cc @corngood . Anybody else who could be interested?

Would you agree to remove the chicken-4 ecosystem? The upstream project has not seen an update in almost 2 years. Is there any reason to use chicken-4 over chicken-5?

also:
  - closes #119085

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206949
base-commit: a3cff1f0527ba7a5be7ac7a802002c3dab267a94
