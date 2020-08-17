From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: remove enableParallelBuilding
Date: Mon, 17 Aug 2020 06:58:53 +0000
Message-ID: <95657.patch.b5ee673288f3@nixpkgs.nixlore.dev>
In-Reply-To: <95657@nixpkgs.nixlore.dev>
References: <95657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95657/commits/b5ee673288f3fd63de1694f3688333da952e7e87
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 6 ------
 pkgs/development/go-modules/generic/old.nix     | 6 ------
 2 files changed, 12 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index c15502387211..825b3fb8ee8a 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -26,9 +26,6 @@
 
 , modSha256 ? null
 
-# We want parallel builds by default
-, enableParallelBuilding ? true
-
 # Disabled flag
 , disabled ? false
 
@@ -193,9 +190,6 @@ let
       else
         touch $TMPDIR/buildFlagsArray
       fi
-      if [ -z "$enableParallelBuilding" ]; then
-          export NIX_BUILD_CORES=1
-      fi
       for pkg in $(getGoDirs ""); do
         echo "Building subPackage $pkg"
         buildGoDir install "$pkg"
diff --git a/pkgs/development/go-modules/generic/old.nix b/pkgs/development/go-modules/generic/old.nix
index 42b446b9fa86..37f2843e70ba 100644
--- a/pkgs/development/go-modules/generic/old.nix
+++ b/pkgs/development/go-modules/generic/old.nix
@@ -20,9 +20,6 @@
 # this in nixpkgs as Hydra won't build those packages.
 , modSha256
 
-# We want parallel builds by default
-, enableParallelBuilding ? true
-
 # Disabled flag
 , disabled ? false
 
@@ -161,9 +158,6 @@ let
       else
         touch $TMPDIR/buildFlagsArray
       fi
-      if [ -z "$enableParallelBuilding" ]; then
-          export NIX_BUILD_CORES=1
-      fi
       for pkg in $(getGoDirs ""); do
         echo "Building subPackage $pkg"
         buildGoDir install "$pkg"
