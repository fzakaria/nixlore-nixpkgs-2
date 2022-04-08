From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] resholve: 0.6.9 -> 0.8.0 + API reorganization
Date: Fri, 08 Apr 2022 17:40:17 +0000
Message-ID: <167905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167905
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada This one's a little chunky (but less complex than it looks; a lot of the churn is just renames). Do you have bandwidth/interest this time around?

###### Description of changes

- Update resholve to 0.8.0
    - [0.7.0](https://github.com/abathur/resholve/blob/master/CHANGELOG.md#v070-april-8-2022) fixes a few issues and improves resholve's ability to handle packages that invoke intra-package executables.
    - [0.8.0](https://github.com/abathur/resholve/blob/master/CHANGELOG.md#v080-april-8-2022) reorganizes resholve's Nix api (folding it into resholve's passthru, renaming functions).
- Update binlore, a dependency for resholve's Nix API, to 0.2.0 ([changelog](https://github.com/abathur/binlore/blob/main/CHANGELOG.md#v020-april-7-2022))
- Track upstream changes to resholve's Nix API; add aliases and a release note noting the renames. (There's a more verbose description of the reorganization in https://github.com/abathur/resholve/commit/bb29c2402e55353ec04f7fa45d338f93b56ea5fa)
- Change `pkgs/` uses of `resholvePackage` to `resholve.mkDerivation`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review:
Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- bash-preexec
- bashup-events32
- bashup-events44
- bats
- pdf2odt
- resholve
- shunit2
- yadm

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  10 packages built:

- arch-install-scripts
- bash-preexec
- bashup-events32
- bashup-events44
- bats
- dgoss
- pdf2odt
- resholve
- shunit2
- yadm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167905
base-commit: d7fbc9308a4809bcc44e7384dc4fa1fa13583102
