From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hakyll: unbreak
Date: Thu, 19 Nov 2020 13:37:51 +0000
Message-ID: <104273.patch.b6f17bfc11a0@nixpkgs.nixlore.dev>
In-Reply-To: <104273@nixpkgs.nixlore.dev>
References: <104273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104273/commits/b6f17bfc11a037bafc63b800ee200761ad7fe1d8
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 10 ++-
 .../haskell-modules/hackage-packages.nix      |  1 -
 .../haskell-modules/patches/hakyll.patch      | 64 +++++++++++++++++++
 3 files changed, 71 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/hakyll.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 12b75157b065..778047891d99 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -140,11 +140,15 @@ self: super: {
   barbly = addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit;
 
   # Hakyll's tests are broken on Darwin (3 failures); and they require util-linux
-  hakyll = if pkgs.stdenv.isDarwin
-    then dontCheck (overrideCabal super.hakyll (drv: {
+  hakyll = let
+    patched-hakyll = overrideCabal super.hakyll (drv: {
+      patches = [ ./patches/hakyll.patch ];
+    });
+  in if pkgs.stdenv.isDarwin
+    then dontCheck (overrideCabal patched-hakyll (drv: {
       testToolDepends = [];
     }))
-    else super.hakyll;
+    else patched-hakyll;
 
   double-conversion = if !pkgs.stdenv.isDarwin
     then super.double-conversion
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ab776459b874..d5741990af17 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -112530,7 +112530,6 @@ self: {
        description = "A static website compiler library";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {inherit (pkgs) utillinux;};
 
   "hakyll-R" = callPackage
diff --git a/pkgs/development/haskell-modules/patches/hakyll.patch b/pkgs/development/haskell-modules/patches/hakyll.patch
new file mode 100644
index 000000000000..65d1bc39242f
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/hakyll.patch
@@ -0,0 +1,64 @@
+diff --git a/hakyll.cabal b/hakyll.cabal
+index c80c392..e7af07d 100644
+--- a/hakyll.cabal
++++ b/hakyll.cabal
+@@ -188,7 +188,7 @@ Library
+     resourcet            >= 1.1      && < 1.3,
+     scientific           >= 0.3.4    && < 0.4,
+     tagsoup              >= 0.13.1   && < 0.15,
+-    template-haskell     >= 2.14     && < 2.16,
++    template-haskell     >= 2.14     && < 2.17,
+     text                 >= 0.11     && < 1.3,
+     time                 >= 1.8      && < 1.10,
+     time-locale-compat   >= 0.1      && < 0.2,
+@@ -232,7 +232,7 @@ Library
+     Other-Modules:
+       Hakyll.Web.Pandoc.Binary
+     Build-Depends:
+-      pandoc          >= 2.0.5    && < 2.10,
++      pandoc          >= 2.10     && < 2.11,
+       pandoc-citeproc >= 0.14     && < 0.18
+     Cpp-options:
+       -DUSE_PANDOC
+@@ -265,7 +265,7 @@ Test-suite hakyll-tests
+ 
+   Build-Depends:
+     hakyll,
+-    QuickCheck                 >= 2.8  && < 2.14,
++    QuickCheck                 >= 2.8  && < 2.15,
+     tasty                      >= 0.11 && < 1.4,
+     tasty-hunit                >= 0.9  && < 0.11,
+     tasty-quickcheck           >= 0.8  && < 0.11,
+@@ -327,4 +327,4 @@ Executable hakyll-website
+     base      >= 4     && < 5,
+     directory >= 1.0   && < 1.4,
+     filepath  >= 1.0   && < 1.5,
+-    pandoc    >= 2.0.5 && < 2.10
++    pandoc    >= 2.10  && < 2.11
+diff --git a/lib/Hakyll/Web/Pandoc/Binary.hs b/lib/Hakyll/Web/Pandoc/Binary.hs
+index deeaf08..5d3efea 100644
+--- a/lib/Hakyll/Web/Pandoc/Binary.hs
++++ b/lib/Hakyll/Web/Pandoc/Binary.hs
+@@ -14,6 +14,10 @@ import           Text.Pandoc
+ 
+ instance Binary Alignment
+ instance Binary Block
++instance Binary Caption
++instance Binary Cell
++instance Binary ColSpan
++instance Binary ColWidth
+ instance Binary CSL.Reference
+ instance Binary Citation
+ instance Binary CitationMode
+@@ -29,5 +33,11 @@ instance Binary REF.Literal
+ instance Binary REF.RefDate
+ instance Binary REF.RefType
+ instance Binary REF.Season
++instance Binary Row
++instance Binary RowHeadColumns
++instance Binary RowSpan
+ instance Binary STY.Agent
+ instance Binary STY.Formatted
++instance Binary TableBody
++instance Binary TableFoot
++instance Binary TableHead
