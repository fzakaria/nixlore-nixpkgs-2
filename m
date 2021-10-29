From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib: Expand list of supported platforms
Date: Fri, 29 Oct 2021 20:07:35 +0000
Message-ID: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[RFC #112](https://github.com/NixOS/rfcs/pull/112) has raised the question of what the source of truth is about the platforms supported in Nixpkgs. [RFC #46](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) specified the authoritative source would be the Nixpkgs manual but this hasn't happened yet.

Recently, `lib/systems/supported.nix` was added and this seems like a suitable authoritative source. A Nixpkgs manual section could be auto-generated based on this file. However, this file only lists the platforms that the Hydra CI builds for, so we need to add the other tiers and platforms.

I have added the platforms as they are listed in [RFC #46](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) almost verbatim because they include the compiler and libc and further properties like which linker or whether the platform uses static libraries. Should this  rather use system triples as in `lib/systems/examples.nix`, e.g., `aarch64-unknown-linux-android`? Or perhaps platforms should be represented as attrsets rather than strings?

The RFC also specifies `x86_64-illumos` while `lib/systems/doubles.nix` has `x86_64-solaris` for illumos. Is either one canonical and are there other platforms with multiple identifiers?

This PR is opened to support NixOS/rfcs#113.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143732
base-commit: 883fd35c940aa304654f9bc796e6d53ad627a9c8
