From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ms-toolsai.jupyter: 2021.5.745244803 -> 2021.9.1101343141
Date: Fri, 15 Oct 2021 14:52:49 +0000
Message-ID: <141772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141772
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also patches the extension to fix the observed load issue.

###### Motivation for this change

Fix broken extension observed on both stable (21.05) and unstable.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Tested the extension using `code ` from the following nix env:
```bash
$ nix-shell -I nixpkgs=. -p 'with import <nixpkgs> {}; vscode-with-extensions.override{ vscodeExtensions = with vscode-extensions; [ ms-toolsai.jupyter ]; }'
```
Extension now properly load and is able to open and edit `*.ipynb` files.

Might be a good thing to backport to 21.05 as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141772
base-commit: 04ae66b2ea5bc96eeffe14ed04d0467ab773bafc
