From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gd: 2.3.3 -> 2.3.2 + patch for partial CVE-2021-40812 fix
Date: Wed, 22 Sep 2021 18:27:48 +0000
Message-ID: <138981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138981
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
2.3.3 breaks some php builds - see https://github.com/NixOS/nixpkgs/pull/138417#issuecomment-924456709

The patch for the partial https://nvd.nist.gov/vuln/detail/CVE-2021-40812 fix applies cleanly to 2.3.2 and is quite clearly still valid. `gd_bmp.c` hadn't even seen any other changes since 2.3.2.

This doesn't actually fix a vulnerability itself, but marked with `severity: security` because once this is merged I can backport it to make up for reverting the `staging-21.05` backport in #138851, and we can roll out the partial fix to stable.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138981
base-commit: 42ade1cfa39a191d3c71cd65581cdacfe01e1564
