From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Thu, 08 Sep 2022 00:11:24 +0000
Message-ID: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Perform a general best-practices cleanup of `nuget-to-nix.sh`, and add support for the OData API offered at https://powershellgallery.com/

Fixes #190202.

- Support the powershellgallery.com OData API.
- Avoid using `set -e` for the reasons given in [BashFAQ #105](https://mywiki.wooledge.org/BashFAQ/105#Exercises).
- Avoid using `set -u` for the reasons given in [BashFAQ #112](https://mywiki.wooledge.org/BashFAQ/112)
- Prevent partial matches with the exclusions list from causing an exclusion to be found.
- Avoid parsing XML with sed. Use libxslt via XMLStarlet where XML parsing cannot be avoided; extract data from filenames instead of file content where it can.
- Add xmlstarlet to dependency set; sort dependencies for reduced likelihood of conflicts should additions take place in the future.
- Use `mktemp -t` to honor `TMPDIR` instead of hardcoding `/tmp`.
- Avoid expanding `tmpfile` content during EXIT trap definition to avoid shell injection via hostile TMPDIR locations.
- Avoid repeatedly reopening `tmpfile` every time a new record needs to be written to it.
- Avoid running `grep` to check for exclusions when no exclusions file is provided.
- Use `grep -q` to let grep against the exclusions file exit early when a match is found, rather than needing to process the remainder of input, and to tell it that writing output is unnecessary.
- Avoid writing header of output line until all URLs have been processed, so our stdout stays empty unless we're likely to succeed.

@IvarWithoutBones

###### Things done

- Built on platform(s) _Doesn't really apply, no compiled code_
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190219
base-commit: a4a0d32549ab5c8d20044d1c538e215f55469db3
