From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.cabal2nix-latest: use unstable-YYYY-MM-DD format
Date: Tue, 04 May 2021 10:56:10 +0000
Message-ID: <121679.patch.e30cf42f0cd5@nixpkgs.nixlore.dev>
In-Reply-To: <121679@nixpkgs.nixlore.dev>
References: <121679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121679/commits/e30cf42f0cd541763671baf57d084d89face9463
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the preferred format for things fetched from git or similar that
are not proper releases: https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

Also we should think about making name and attribute name more
consistent: cabal2nix-latest -> cabal2nix-unstable
---
 maintainers/scripts/haskell/update-cabal2nix-latest.sh | 2 +-
 pkgs/development/haskell-modules/cabal2nix-latest.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/haskell/update-cabal2nix-latest.sh b/maintainers/scripts/haskell/update-cabal2nix-latest.sh
index 1f22bb1792f8..e8018e1384d8 100755
--- a/maintainers/scripts/haskell/update-cabal2nix-latest.sh
+++ b/maintainers/scripts/haskell/update-cabal2nix-latest.sh
@@ -14,4 +14,4 @@ commit="$(jq -r .commit.sha <<< "$head_info")"
 date="$(date "--date=$(jq -r .commit.commit.committer.date <<< "$head_info")" +%F)"
 # generate nix expression from cabal file, replacing the version with the commit date
 echo '# This file defines cabal2nix-latest, used by maintainers/scripts/haskell/regenerate-hackage-packages.sh.' > pkgs/development/haskell-modules/cabal2nix-latest.nix
-cabal2nix "https://github.com/NixOS/cabal2nix/archive/$commit.tar.gz" | sed -e 's/version = ".*"/version = "'"$date"'"/' >> pkgs/development/haskell-modules/cabal2nix-latest.nix
+cabal2nix "https://github.com/NixOS/cabal2nix/archive/$commit.tar.gz" | sed -e 's/version = ".*"/version = "'"unstable-$date"'"/' >> pkgs/development/haskell-modules/cabal2nix-latest.nix
diff --git a/pkgs/development/haskell-modules/cabal2nix-latest.nix b/pkgs/development/haskell-modules/cabal2nix-latest.nix
index 75c9de963a07..a8b37e4e46e1 100644
--- a/pkgs/development/haskell-modules/cabal2nix-latest.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-latest.nix
@@ -8,7 +8,7 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "2021-05-01";
+  version = "unstable-2021-05-01";
   src = fetchzip {
     url = "https://github.com/NixOS/cabal2nix/archive/849a3507c849e3e2331efbc5ebe391b70a215ddc.tar.gz";
     sha256 = "0g91d2bd72l3kkykc47a2raymvgw6427n7cg9ayzvrpldkd0silc";
