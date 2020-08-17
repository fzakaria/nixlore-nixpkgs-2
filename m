From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildGoPackage: remove enableParallelBuilding
Date: Mon, 17 Aug 2020 06:58:54 +0000
Message-ID: <95657.patch.21c13d6e3cf6@nixpkgs.nixlore.dev>
In-Reply-To: <95657@nixpkgs.nixlore.dev>
References: <95657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95657/commits/21c13d6e3cf627bcd067663e48da9118e5a5820b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-packages/generic/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 54d1c743bee0..ac1f5049270a 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -7,9 +7,6 @@
 , preFixup ? ""
 , shellHook ? ""
 
-# We want parallel builds by default
-, enableParallelBuilding ? true
-
 # Disabled flag
 , disabled ? false
 
@@ -168,9 +165,6 @@ let
       else
         touch $TMPDIR/buildFlagsArray
       fi
-      if [ -z "$enableParallelBuilding" ]; then
-          export NIX_BUILD_CORES=1
-      fi
       for pkg in $(getGoDirs ""); do
         buildGoDir install "$pkg"
       done
@@ -233,8 +227,6 @@ let
       { inherit go; } //
       lib.optionalAttrs (goPackageAliases != []) { inherit goPackageAliases; };
 
-    enableParallelBuilding = enableParallelBuilding;
-
     meta = {
       # Add default meta information
       homepage = "https://${goPackagePath}";
