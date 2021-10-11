From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Mon, 11 Oct 2021 00:38:43 +0000
Message-ID: <141221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Similar functions are implemented by `yarn2nix` and `poetry2nix` to search for the `spdxId` match in `lib.licenses`

It is worth it to be part of the standard library, so that we don't have to reinvent the wheel.

Breaking changes: Renaming from `yarn2nix-moretea.spdxLicense` to `yarn2nix-moretea.getLicenseFromSpdxId` is a breaking change that only affects people who call the function directly.

Some questions:
1.  lib/meta is chosen simply because of the `meta.license` attribute. Should the function be put somewhere else?
2.  Does it need some tests? Where should I put them?
3.  Should we use a shorter name?

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141221
base-commit: b84bf1f3c356dc018a0113ec380cb373d8f53bec
