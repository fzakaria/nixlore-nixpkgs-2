From: "kk-boop" <kk-boop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qdigidoc: 4.2.8 -> 4.2.9
Date: Sun, 19 Dec 2021 18:31:27 +0000
Message-ID: <151353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151353
X-GitHub-Login: kk-boop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Move the EU-LOTL input to track the pivot lists, where they are content-locked for the given address, instead of having changing content under the same URL. This makes this input stable with regards to the hash, but contents will not always be most up-to-date. This is a minor issue, as currently DigiDoc only caches the Estonian list in the binary anyway, which will always be attempted to be updated from the internet, and when offline, the installation manual of DigiDoc instructs to the update the TSLs offline (guide available at https://www.id.ee/en/article/manual-installation-of-trust-service-status-lists-of-certificates-in-digidoc-client-2/), and will alert when the list is out of date.

Minor version update to qdigidoc, 4.2.8 -> 4.2.9.

Migrate qdigidoc package to pull the source from release assets, as that should enable nixpkgs-update to automatically submit PRs for this package in the future.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151353
base-commit: d17cf159e1151c3b17de53aceea4b87ce3cecf57
