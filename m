From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Thu, 22 Jul 2021 13:07:20 +0000
Message-ID: <131076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For context, this PR is mostly the result of a multi-day yak shave I embarked on to get `emacsPackages.elpaPackages.ada-mode` to work properly by building the Ada executables that are distributed with it.

This required to:

* Package the GPRbuild build tool which required packaging the XML/Ada library as well
* Package gnatcoll-xref which required packaging:
  * gnatcoll-core
  * gnatcoll-iconv
  * gnatcoll-sql
  * gnatcoll-sqlite
* When packaging those gnatcoll packages we basically got all the other `gnatcoll-*` packages for basically free

For a more in depth description, I'd recommend the fairly extensive commit messages and the comments in the derivations.

Also for anyone interested: While working on this I discovered that GNAT is quite inferior to other compilers in nixpkgs in the sense that we can't yet build a cross compiler version of it. I've started working on this and will try to add this in a future PR.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131076
base-commit: d905ae22c60cafa7f94938c639d4518e1ddddcfa
