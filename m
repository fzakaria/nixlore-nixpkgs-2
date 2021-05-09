From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 01:42:40 +0000
Message-ID: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### This Merge

This is the regularly happening merge of the `haskell-updates` branch into `master`.

This branch is being continually build and tested by hydra at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates.

I will aim to merge this PR **until 2021-05-14**. If I can merge it earlier, there might be successor PRs in that time window. As part of our rotation @cdepillabout will continue these merges from 2021-05-15 to 2021-05-28.

### haskellPackages Workflow Summary

Our workflow is currently described at https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830816599.

The short version is this:
* We regularly update the stackage and hackage pins on `haskell-updates` (normally at the beginning of a merge window).
* The community fixes builds of Haskell packages on that branch.
* We aim at at least one merge of `haskell-updates` into `master` every two weeks.
* We only do the merge if the `mergeable` job is succeeding on hydra.
* If a maintained package is still broken at the time of merge, we will only merge if the maintainer has been pinged 7 days in advance. (If you care about a Haskell package, become a maintainer!)
---
This is the follow-up to #122117.

---
### Scan for unbroken packages

This pull request is special in the sense that I haven‘t bumped stackage or hackage at the moment. I don‘t want anything confounding happening right now.

I have thrown away the `broken` list and now we will try to let hydra build all hackage packages once. When this evaluation is over I will mark all failing builds broken again.

After that we can go back to business as usual.

During this time merging fixes for broken packages is okay but we should try not to touch anything that is deep down in the dependency chain so that we don‘t case an unnecessary huge number of hydra builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122286
base-commit: 92c5a672b322afd85342423871883a02936f42d7
