From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] maintainers/haskell: unpack hackage data in all-cabal-hashes
Date: Sat, 18 Sep 2021 11:08:39 +0000
Message-ID: <138407.patch.253a88f39355@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407/commits/253a88f39355ee63a33e5b2d92ca1d5d188bfd3c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/haskell/regenerate-hackage-packages.sh       | 5 ++---
 pkgs/data/misc/hackage/default.nix                       | 9 +++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
index 285f6ed7cf94..ec078e000a4e 100755
--- a/maintainers/scripts/haskell/regenerate-hackage-packages.sh
+++ b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
@@ -20,9 +20,8 @@ HACKAGE2NIX="${HACKAGE2NIX:-hackage2nix}"
 # See: https://github.com/NixOS/nixpkgs/pull/122023
 export LC_ALL=C.UTF-8
 
-extraction_derivation='with import ./. {}; runCommand "unpacked-cabal-hashes" { } "tar xf ${all-cabal-hashes} --strip-components=1 --one-top-level=$out"'
-unpacked_hackage="$(nix-build -E "$extraction_derivation" --no-out-link)"
-config_dir=pkgs/development/haskell-modules/configuration-hackage2nix
+unpacked_hackage="$(nix-build -A all-cabal-hashes.unpacked --no-out-link)"
+config_dir="pkgs/development/haskell-modules/configuration-hackage2nix"
 
 echo "Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ..."
 "$HACKAGE2NIX" \
diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index e559281303d7..80d60b8f8f9f 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,10 +1,15 @@
 # Hackage database snapshot, used by maintainers/scripts/regenerate-hackage-packages.sh
 # and callHackage
-{ fetchurl }:
+{ fetchurl, runCommand, all-cabal-hashes }:
 let
   pin = builtins.fromJSON (builtins.readFile ./pin.json);
 in
 fetchurl {
   inherit (pin) url sha256;
-  passthru.updateScript = ../../../../maintainers/scripts/haskell/update-hackage.sh;
+  passthru = {
+    updateScript = ../../../../maintainers/scripts/haskell/update-hackage.sh;
+    unpacked = runCommand "unpacked-cabal-hashes" {} ''
+      tar xf ${all-cabal-hashes} --strip-components=1 --one-top-level=$out
+    '';
+  };
 }
