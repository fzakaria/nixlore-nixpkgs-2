From: "eliecharra" <eliecharra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] driftctl: 0.17.0 -> 0.18.0 and clean up the expression
Date: Mon, 29 Nov 2021 16:05:47 +0000
Message-ID: <147896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147896
X-GitHub-Login: eliecharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hi there, I've improved many things on driftctl side to make nix packaging a way more easier.

- `driftctl: 0.17.0 -> 0.18.0` Bump driftctl to the latest version
- `driftctl: Remove useless test workarounds` Should be fixed with : https://github.com/cloudskiff/driftctl/pull/1237 and https://github.com/cloudskiff/driftctl/pull/1236
- `driftctl: Remove dirty sed in flavor of ldflags` We already use ldflags for that purpose, this is cleaner than a sed
- `driftctl: Better way to disable telemetry` We added a single entry point to disable all telemetry related stuff here https://github.com/cloudskiff/driftctl/pull/1238. 
- Apply changes since driftctl moved from `cloudskiff` org to `snyk`

Happy to discuss about the latest one and the policy we want to have about telemetry and OSS community 🙏🏻 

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
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147896
base-commit: 3668cf87bded673fc25cd0dd83406aa124fcc33c
