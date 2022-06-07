From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 07 Jun 2022 12:19:23 +0000
Message-ID: <176701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This will add `passthru.schema_version` to be used as default value for the adguardhome module.
It will also update the `update.sh` to keep this in sync with the version by inspecting the sourcecode.

Fixes #173938

###### Other notes

There is also a change in `update.sh` to open up the path for `aarch64-darwin`. If this PR merges, I'll open a second one to bump the version and add the platform.

This might break existing configs, if they use deprecated values that don't appear in newer `schema_version`s **and** `schema_version` wasn't set explicitly. Explicit declarations of `schema_version` always have higher priority.

Might also be relevant for https://github.com/AdguardTeam/AdGuardHome/issues/4067 as we have an automated way of getting the `schema_version` from github (although I don't feel like this approach is entirely stable).

Maintainers:
@numkem
@iagocq

Other relevant pings:
@rickhull Opened the issue
@mario-kr Validated lost values due to wrong `schema_version`
@aanderse Recommended grabbing the newest `schema_version` (https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1148494449)

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176701
base-commit: 0ad1d02c6938db498d7ba7ca23a6ca48176bb4e9
