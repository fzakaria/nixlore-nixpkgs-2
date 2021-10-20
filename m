From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Wed, 20 Oct 2021 21:27:39 +0000
Message-ID: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`ghc-vis` is currently broken because it doesn't support library profiling, as noted in:
> http://felsin9.de/nnis/ghc-vis/#installation

###### Things done
I disabled library profiling and that seemed to fix the build though there's this caveat I tried to explain in the commit description that I haven't been able to figure out. As far as I understand the problem is caused by the fact that `ghc-vis` is a library but functions as an executable, one that needs `dot` (provided by `graphviz`) at runtime. Including `graphviz` in my shell works around the issue.

Since the said package already is listed as a dependency I think it's somewhat OK but I'd appreciate suggestions on how to make it work out of the box so I can add it in a future PR.

Oh and I took the liberty of adding myself as the maintainer for `ghc-vis` as well. :)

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
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142425
base-commit: 9e02d3ebd6aa7b1676add8c4bd60b3f0622ff6b1
