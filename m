From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: remove unnecessary Cargo.lock patches
Date: Thu, 07 Oct 2021 15:28:28 +0000
Message-ID: <140864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140864
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

a lot of patches that adds `Cargo.lock` can be avoided by using the crates.io version of the package
I might have a sequel to this in the future

sandboxfs: switch to fetchCrate, remove patch
fac-build: 0.5.3 -> 0.5.4, switch to fetchCrate, remove patch
svd2rust: switch to fetchCrate, remove patch
elfx86exts: remove unused patch
effitask: 1.4.0 -> 1.4.1, fix build, remove patch
doh-proxy-rust: 0.3.8 -> 0.9.2, switch to fetchCrate, remove patch
fst: fix version, switch to fetchCrate, remove patch
cargo-license: 0.3.0 -> 0.4.2, switch to fetchCrate, remove patch
cargo-update: 4.1.2 -> 7.0.1, switch to fetchCrate, remove patch
wyvern: switch to fetchCrate, remove patch

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140864
base-commit: 46c22f8932d3d0eb8e509293f2ac42cf08417997
