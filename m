From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hasura-graphql-engine: add Lassulus as maintainer for additional packages
Date: Sun, 22 Aug 2021 02:48:24 +0000
Message-ID: <135164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135164
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/134404 bumped Hasura to 2.0.7.  In this PR, additional non-hackage deps were added for `ekg-core` and `ekg-json`.

The problem with this is that these new packages are dependencies of `haskellPackages.graphql-engine` and they need more recent versions of `hspec` to compile.  `haskellPackages.graphql-engine` uses `overrideScope`, so the `ekg-core` and `ekg-json` dependencies end up compiling correctly.

The problem is that the packages `haskellPackages.hasura-ekg-core` and `haskellPackages.hasura-ekg-json` don't end up compiling correctly because they don't have the correct hspec override.

Normally this wouldn't be a problem, since it is unlikely anyone would directly use `haskellPackages.hasura-ekg-core` and `haskellPackages.hasura-ekg-json`.  However, in our tooling for the `haskell-updates` branch, we try to automatically mark packages in `haskellPackages` as broken.  If `haskellPackages.hasura-ekg-core` and `haskellPackages.hasura-ekg-json` don't have the necessary overrides, they appear as broken (even though they are actually fine in `graphql-engine.overrideScope`).

In order to fix this, I've added the necessary overrides for `haskellPackages.hasura-ekg-core` and `haskellPackages.hasura-ekg-json` in this PR.  I've also added @Lassulus as a maintainer for all the dependent packages of `haskellPackages.graphql-engine`, so Lassulus will get pinged when any of those packages fails to build.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135164
base-commit: 4c4f7353fa302c890a8a5148318c16f7c25906e1
