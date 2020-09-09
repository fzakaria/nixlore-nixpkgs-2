From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.hakyll: fix build by appending the patches from https://github.com/jaspervdj/hakyll/pull/787
Date: Wed, 09 Sep 2020 16:34:56 +0000
Message-ID: <97563.patch.2be6b34280a0@nixpkgs.nixlore.dev>
In-Reply-To: <97563@nixpkgs.nixlore.dev>
References: <97563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97563/commits/2be6b34280a057d6fc47e804b43f53c4e9da0ff2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 ++++++++++++++++-
 .../configuration-hackage2nix.yaml              |  1 -
 .../haskell-modules/hackage-packages.nix        |  2 --
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0a61c0accb4a..9d7b2e6eae16 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -144,7 +144,22 @@ self: super: {
     then dontCheck (overrideCabal super.hakyll (drv: {
       testToolDepends = [];
     }))
-    else super.hakyll;
+    else overrideCabal super.hakyll {
+      patches = [
+        (pkgs.fetchpatch {
+          url = "https://github.com/jaspervdj/hakyll/pull/787/commits/b71955f7db1fd6532d3988be671281d1f6fcdd1d.patch";
+          sha256 = "Q9dFJpd9vmV1StjBpscDymprdF0Cdfil/tHD6c/ejBs=";
+        })
+        (pkgs.fetchpatch {
+          url = "https://github.com/jaspervdj/hakyll/pull/787/commits/d5197f78ca42264e506acca2735293704495f0a0.patch";
+          sha256 = "ogOBWviarMUc4rGaqAZiIePd9aRehvXwHOIoGIT+kgI=";
+        })
+        (pkgs.fetchpatch {
+          url = "https://github.com/jaspervdj/hakyll/pull/787/commits/d2bd8a4b0a42a547c79cef2035ee8f538417ea47.patch";
+          sha256 = "e3kx5TeCF2CO0Yp9iDke9UvIc4yigWF0zGdYG3Vf3xY=";
+        })
+      ];
+    };
 
   double-conversion = if !pkgs.stdenv.isDarwin
     then super.double-conversion
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c62e3a160e80..96e89ca40ed1 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5666,7 +5666,6 @@ broken-packages:
   - hakismet
   - hakka
   - hako
-  - hakyll
   - hakyll-agda
   - hakyll-blaze-templates
   - hakyll-contrib
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 513ef0fc21cb..83c17a0c04d5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -112555,8 +112555,6 @@ self: {
        testToolDepends = [ utillinux ];
        description = "A static website compiler library";
        license = stdenv.lib.licenses.bsd3;
-       hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {inherit (pkgs) utillinux;};
 
   "hakyll-R" = callPackage
