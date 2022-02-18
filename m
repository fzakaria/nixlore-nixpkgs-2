From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Fri, 18 Feb 2022 17:24:40 +0000
Message-ID: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### This Merge

This is not your usual `haskell-updates` rotation! We're bumping the default GHC by one major release.

This branch is being continually built and tested by hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. You may be able to find an up-to-date Hydra build report at [cdepillabout/nix-haskell-updates-status](https://github.com/cdepillabout/nix-haskell-updates-status).

Since this is quite a big change, cleaning up regressions and merging may take longer than usual.

### haskellPackages Workflow Summary

Our workflow is currently described in [`pkgs/development/haskell-modules/HACKING.md`](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/HACKING.md).

The short version is this:
* We regularly update the Stackage and Hackage pins on `haskell-updates` (normally at the beginning of a merge window).
* The community fixes builds of Haskell packages on that branch.
* We aim at at least one merge of `haskell-updates` into `master` every two weeks.
* We only do the merge if the [`mergeable`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/mergeable) job is succeeding on hydra.
* If a [`maintained`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/maintained) package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)

---

This is the follow-up to #160015. Come to [#haskell:nixos.org](https://matrix.to/#/#haskell:nixos.org) if you have any questions.

Rough order of business:

* [x] Update GHC
* [x] Switch to Stackage Nightly, update `hackage2nix` config
* [x] Fix evaluation of package sets
  * [x] 8.8.4
  * [x] 8.10.7
  * [x] 9.0.2
  * [x] 9.2.1
* [x] Try to get all packages that are new dependencies and marked as broken to work (see eval errors tab)
* [x] Check for and fix Regressions
* [ ] Figure out regressions in 8.10.7 set and what to try and keep working (Suggestions on the how very welcome!)
  * [ ] Enable all available plugins in HLS for GHC < 9.0.2
* [x] Empty `broken.yaml` and see what has fixed itself

Closes #163329

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160733
base-commit: b61c4acec6a4fe43a40d917f41ba26d9cbdf2fa4
