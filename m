From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/87] hackage2nix: Split configuration, auto disable hydra builds
Date: Mon, 03 May 2021 21:40:08 +0000
Message-ID: <121627.patch.7f236bd4b245@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/7f236bd4b245b88c3111e627aa2654cb73be3d15
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We split configuration-hackage2nix.yaml into multiple files.  We bump
cabal2nix-unstable to get support for multiple config files in
hackage2nix.

* The file main.yaml is only supposed to be edited by humans.
* The file stackage.yaml is only supposed to be updated by the
  update-stackage.sh
* The file broken.yaml can be edited by humans, but probably future
  helpers will want to insert broken packages into this file based on
  hydra reports.
* The file transitive-broken.yaml is newly introduced to be generated
  by regenerate-transitive-broken-packages.sh

regenerate-transitive-broken-packages.sh makes a nix query (in
transitive-broken-packages.nix) which evaluates all haskellPackages
once with and once without "allowBroken" this way it get's a list of
packages which are broken by some transitive dependency, but does not
disable packages which have eval errors not caused by a broken package.
---
 .../haskell/regenerate-hackage-packages.sh    |    20 +-
 .../regenerate-transitive-broken-packages.sh  |     3 +
 .../haskell/transitive-broken-packages.nix    |    21 +
 maintainers/scripts/haskell/update-hackage.sh |     2 +-
 .../scripts/haskell/update-stackage.sh        |    26 +-
 .../haskell-modules/cabal2nix-unstable.nix    |     6 +-
 .../configuration-hackage2nix.yaml            | 12015 ----------------
 .../configuration-hackage2nix/broken.yaml     |  8865 ++++++++++++
 .../configuration-hackage2nix/main.yaml       |   439 +
 .../configuration-hackage2nix/stackage.yaml   |  2694 ++++
 .../transitive-broken.yaml                    |   121 +
 11 files changed, 12173 insertions(+), 12039 deletions(-)
 create mode 100755 maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
 create mode 100644 maintainers/scripts/haskell/transitive-broken-packages.nix
 delete mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix.yaml
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml

[nixlore: this patch is 501039 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
diff --git a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
diff --git a/maintainers/scripts/haskell/update-hackage.sh b/maintainers/scripts/haskell/update-hackage.sh
diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable.nix b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml

The whole patch: https://github.com/NixOS/nixpkgs/commit/7f236bd4b245b88c3111e627aa2654cb73be3d15.patch
