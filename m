From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Wed, 05 May 2021 20:57:41 +0000
Message-ID: <121839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the change mentioned in https://github.com/NixOS/cabal2nix/pull/494.

It’s still a draft and needs to be adapted after #494 is merged. (This concerns especially the regenerate-hackage-packages script, which is patched to do local things right now.)

Since we have multiple scripts editing hackage2nix config and users also doing that, we decided it would be prudent to split the config in multiple files.

This also introduces a script to disable the build of packages which have a broken eval caused by broken dependencies in haskellPackages.

Our dream is that we can drastically reduce the number of packages that we need to mark as broken manually by propagating the dontDistribute flag to reverse dependencies automatically.
This has the added benefit that if a package is fixed reverse dependencies have the chance of also being fixed without human intervention.

I have a few false positives (mostly elm packages) right now which get disabled on hydra for reasons not transparent to me. Need to investigate that.

Also commit messages and code could use more documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121839
base-commit: d75130019b38ef8ceb2d62a5d868ea4a31242b6e
