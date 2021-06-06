From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Sun, 06 Jun 2021 16:45:06 +0000
Message-ID: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### This Merge
 
This PR is the regular merge of the `haskell-updates` branch into `master`.
 
This branch is being continually built and tested by hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.
 
I will aim to merge this PR **by 2021-06-11**. If I can merge it earlier, there might be successor PRs in that time window. As part of our rotation @maralorn will continue these merges from 2021-06-12 to 2021-06-26.
 
### haskellPackages Workflow Summary
 
Our workflow is currently described in
[`pkgs/development/haskell-modules/HACKING.md`](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/HACKING.md).
 
The short version is this:
* We regularly update the Stackage and Hackage pins on `haskell-updates` (normally at the beginning of a merge window).
* The community fixes builds of Haskell packages on that branch.
* We aim at at least one merge of `haskell-updates` into `master` every two weeks.
* We only do the merge if the `mergeable` job is succeeding on hydra.
* If a maintained package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)
 
---
 
This is the follow-up to #125429. ~~This PR aims to update our default GHC version to 8.10.5.~~ GHC 8.10.5 has been tested as part of this PR. The conclusion is that it's not worth updating for now: https://github.com/NixOS/nixpkgs/pull/125977#issuecomment-856634588 New PR for GHC 8.10.5 is #126195.

If I get to it, I have the following additional plans to work towards improvements of mostly our GHC derivation, but they are not a hard requirement for merging this PR:

* [ ] Add GHC 9.2 (#124999)
* [x] Improve GHC on Darwin (#125367) and ~~get `tests.writers.x86_64-darwin` to work again~~ (faill because of rust as well)
* [ ] Bonus points: Refactor GHC nix expressions
    * [ ] binary
    * [ ] source-built
* [ ] Add a way to specify test flags in a clean way in `generic-builder.nix` (#126364)
* [ ] Clean up some failing `x86_64-darwin` and `aarch64-linux` builds by updating `unsupported-platforms`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125977
base-commit: 9b69650e6ad76a413f58f449313bf4623787e2b4
