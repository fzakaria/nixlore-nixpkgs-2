From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snowflake: init at 1.1.0
Date: Wed, 20 Oct 2021 14:38:06 +0000
Message-ID: <142367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142367
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
!!!WIP!!!
Add snowflake, a Tor pluggable transport. The derivation is mostly identical to the one for obfs4.

I asked the upstream developers about packaging considerations and a couple things need to be done here before it's ready for push. Posting the mostly done WIP to ask for feedback / assistance.

- One file in this project (common/nat/nat.go) has a separate license from the the rest. Rather than being BSD3, it's licensed under the expat license. I'm not sure how to indicate this in the derivation.
- The developers also mentioned that only 2 of the generated executables from building the Go module should be included in the package. I'm not sure how to do this using `buildGoModule`
- A module would be nice to allow users to run snowflake servers more easily, but I think that is more suitable for another PR?



###### Things done


- Built on platform(s)
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/142367
base-commit: cb2ca8df3e8ef23c28715fa2e155555bcfcaa7be
