From: "anticomputer" <anticomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Thu, 14 Apr 2022 01:29:55 +0000
Message-ID: <168571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571
X-GitHub-Login: anticomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- update: v2.8.2 to v2.8.5
- bugfix: support codeql database creation on nixos linux64 by swapping out the binary packaged java distribution for the nixos jdk11 distribution

The existing nixpkgs codeql package performs a sed operation to set a static path to nixpkgs jdk11 for the main codeql executable. However there are many other executables that need to be able to resolve a functioning java home inside the codeql binary distribution, including database extractors and autobuilders and they also depend on CODEQL_DIST and CODEQL_PLATFORM to resolve java home.

This update swaps out the codeql java distribution in its entirety by symlinking against nixpkgs jdk11 as well as enabling the autopatchElfhook such that all database extractors and autobuilders actually function on nixos. This means CODEQL_DIST and  CODEQL_PLATFORM are consistently correct for all binary dependencies inside the codeql distribution.

Prior to this update you could only use codeql main commands, i.e. run queries. This version of the package also enables you to create new databases.

Known issues:

The csharp extractor depends on an old version of libttng-ust (.so.0), nixpkgs currently ships a more modern version (.so.1), which makes autopatchElf fail against the csharp extractor. This means csharp extraction currently does not work on nixpkgs codeql.  This update ignores this dependency failure. All other extractors and autobuilders patch and function correctly. Once the codeql csharp extractor updates to a more recent libttng-ust dependency in a future release, this will automatically resolve itself.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168571
base-commit: 569f8c87c00ca28189c5e7a62fe458b74ee019c4
