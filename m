From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Thu, 16 Sep 2021 19:34:09 +0000
Message-ID: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Using nscd leaks DNS traffic across namespaces, [causes friction](https://github.com/NixOS/nixpkgs/issues/95107) in general.

Fixes: https://github.com/NixOS/nixpkgs/issues/135888
Fixes: https://github.com/NixOS/nixpkgs/issues/105353
Cc:    https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-757347201

This was long suggested in https://github.com/NixOS/nixpkgs/issues/55276.

I ran the avahi tests.

See the commit message(s) and release notes for details.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @zhenyavinogradov @3nprob

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138178
base-commit: 8a9595cfc03e00c1b4883cb001c9ee63a18edc1e
