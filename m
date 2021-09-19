From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Sun, 19 Sep 2021 13:17:35 +0000
Message-ID: <138524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Makes `musl`+`integer-simple` combination unbroken (was marked as broken in PR #130441).
  * This is because the GHC HQ 8.10.7 bindist, in contrast to the 8.10.2 one, does not depend on `gmp`, but was built against `integer-simple` itself.
* Obviates the workaround found in PR #130441.
* PR also includes a technically separate change: Changing `name` for all GHCs so that you can tell whether it's a `-musl` and/or `-integer-simple` variant, making inspection with `nix-store -q --tree` much easier, and copy-pasted nix error messages more obvious (you know which GHC variant failed to build).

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## TODO

* [ ] Check if it works without drawbacks.
* [x] Based on PR #138523, merge that first (easy).
* [ ] This PR updates the various `if stdenv.isAarch64 || stdenv.isAarch32` blocks as well, and I cannot test those, so somebody else needs to help with that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138524
base-commit: bca123beec47978163ca1c7ba7aed2703de5e40f
