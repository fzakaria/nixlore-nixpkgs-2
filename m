From: "waves" <waves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/pounce: init
Date: Sat, 28 Aug 2021 03:52:26 +0000
Message-ID: <136002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136002
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR adds a module for the Pounce IRC bouncer. This module's usage is loosely based on the ZNC module and similarly uses a custom generator to support all possible configuration options. Calico, Pounce's built-in dispatcher, is used to support hosting bouncers for multiple networks over the same port. Usage is documented in a new manual entry.

In addition to the new module, a small patch for LibreSSL was included to fix the generated .pc files so that exec_prefix actually points to the OpenSSL binary (instead of a nonexistent bin folder in the main LibreSSL library derivation). This fixes a longstanding issue in the Pounce package where a few tasks, such as certificate generation, fail because it can't find OpenSSL.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136002
base-commit: 0e24c87754430cb6ad2f8c8c8021b29834a8845e
