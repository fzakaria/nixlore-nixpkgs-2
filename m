From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Thu, 26 Aug 2021 23:23:31 +0000
Message-ID: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pipe: Reduce arguments of pipe away as it is applied in order
  to builtins.foldl'. Inline definition of reverseApply as
  it forces a thunk allocation without any benefits.
- showWarnings: Use builtins.foldl' instead of foldr as builtins.trace
  already enforce strictness. This should be optimal even
  though two extra envs are allocated to flip arguments
  for warn, as builtins.foldl' is iterative underneath.
- toHexString: Index elements in a preallocated lookup table
  as opposed to indexing an attribute set. Attribute identifiers
  can not be raw numbers, so toString must be used which harm performance
  as a single character string must be allocated for each element in
  the base digits array. elemAt avoids the conversion from int to
  string.

###### Motivation for this change
This is a small step in improving evaluation performance.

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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135840
base-commit: 94db887ac729c16e14df87ad16db89221e840fb1
