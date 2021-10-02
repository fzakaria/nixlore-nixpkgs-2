From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] haskellPackages: update stackage and hackage
Date: Sat, 02 Oct 2021 11:06:45 +0000
Message-ID: <140264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140264
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### This Merge

This PR is the regular merge of the `haskell-updates` branch into `master`.

This branch is being continually built and tested by hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.

We roughly aim to merge these `haskell-updates` PRs at least once every two weeks. See the @NixOS/haskell [team calendar](https://cloud.maralorn.de/apps/calendar/p/Mw5WLnzsP7fC4Zky) for who is currently in charge of this branch.

### haskellPackages Workflow Summary

Our workflow is currently described in [`pkgs/development/haskell-modules/HACKING.md`](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/HACKING.md).

The short version is this:
* We regularly update the Stackage and Hackage pins on `haskell-updates` (normally at the beginning of a merge window).
* The community fixes builds of Haskell packages on that branch.
* We aim at at least one merge of `haskell-updates` into `master` every two weeks.
* We only do the merge if the [`mergeable`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/mergeable) job is succeeding on hydra.
* If a [`maintained`](https://hydra.nixos.org/job/nixpkgs/haskell-updates/maintained) package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)

---

This is the follow-up to #139967. Come to [#haskell:nixos.org](https://matrix.to/#/#haskell:nixos.org) if you have any questions.

I don't plan to merge this before Monday and will let @maralorn take over then. The Hackage update was quite small, but introduced some [serious regressions](https://hydra.nixos.org/eval/1709831#tabs-now-fail):

* [x] ghcup (fixed in 8da4d55f72da2272aabfdf073464815480389185)
* [x] hakyll, breaking all its reverse dependencies (fixed in release 4.15.0.1, 2db37a400efa0965e191db04559325c645b1cacd)
  * Upstream issue <https://github.com/jaspervdj/hakyll/issues/887>
  * Course of action is probably either waiting for upstream, disabling the test suite or downgrading to 4.14.*
  * cc @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140264
base-commit: 820cc7decc82f2a5841c0a7789a783f7d1f3af61
