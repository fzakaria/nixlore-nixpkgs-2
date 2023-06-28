From: "Berk Ozkutuk" <ozkutuk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.diagrams-{pandoc,builder,gtk}: Fix some packages in the `diagrams` family
Date: Wed, 28 Jun 2023 19:29:51 +0000
Message-ID: <240399.patch.7343166eed2e@nixpkgs.nixlore.dev>
In-Reply-To: <240399@nixpkgs.nixlore.dev>
References: <240399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240399/commits/7343166eed2e5d5ef1b1c2d71e81248658c04a4c
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Jailbreak `diagrams-pandoc` to relax restrictive upper bounds
  (upstream PR pending)
- Patch `diagrams-builder` to fix the compilation error (upstream PR
  pending)
- Remove the jailbreak on `diagrams-gtk` (upstream PR already merged)
---
 .../haskell-modules/configuration-common.nix  |  23 +++-
 .../configuration-hackage2nix/broken.yaml     |   1 -
 .../transitive-broken.yaml                    |   2 -
 .../haskell-modules/hackage-packages.nix      |   4 -
 .../patches/diagrams-builder-fix-ps.patch     | 113 ++++++++++++++++++
 5 files changed, 134 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/diagrams-builder-fix-ps.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d5d3f3fa3990..15636707837d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2697,8 +2697,27 @@ self: super: {
   # https://github.com/kseo/sfnt2woff/issues/1
   sfnt2woff = doJailbreak super.sfnt2woff;
 
-  # 2023-03-05: restrictive bounds on base https://github.com/diagrams/diagrams-gtk/issues/11
-  diagrams-gtk = doJailbreak super.diagrams-gtk;
+  # 2023-06-28: https://github.com/diagrams/diagrams-builder/pull/36
+  diagrams-builder =
+    overrideCabal (drv: assert drv.version == "0.8.0.5" && drv.revision == "5"; {
+      patches = [ ./patches/diagrams-builder-fix-ps.patch ];
+      # Hackage revisions insert CRLF line endings, so we need to convert it
+      # back to LF before applying the patch
+      prePatch = drv.prePatch or "" + ''
+        "${lib.getBin pkgs.buildPackages.dos2unix}/bin/dos2unix" *.cabal
+      '';
+    }) super.diagrams-builder;
+
+  # 2023-07-08: Restrictive upper bound on base: https://github.com/diagrams/diagrams-cairo/pull/80
+  diagrams-cairo = doJailbreak super.diagrams-cairo;
+
+  # 2023-06-28: https://github.com/diagrams/diagrams-pandoc/pull/21
+  # diagrams-pandoc = assert super.diagrams-pandoc.version == "0.3.1"; doJailbreak super.diagrams-pandoc;
+  diagrams-pandoc = assert super.diagrams-pandoc.version == "0.3.1"; appendPatch (pkgs.fetchpatch {
+    url = "https://github.com/diagrams/diagrams-pandoc/pull/21.patch";
+    hash = "sha256-2V7sn614sBkej2T14QOvBkNDoHbMvwI9taiERHWWA4U=";
+  }) super.diagrams-pandoc;
+
 
   # 2023-03-13: restrictive bounds on validation-selective (>=0.1.0 && <0.2).
   # Get rid of this in the next release: https://github.com/kowainik/tomland/commit/37f16460a6dfe4606d48b8b86c13635d409442cd
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index e3821947cd24..7a45017485e7 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1145,7 +1145,6 @@ broken-packages:
   - dhrun
   - dia-base
   - diagrams-boolean
-  - diagrams-builder
   - diagrams-pdf
   - diagrams-qrcode
   - diagrams-rubiks-cube
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 9006fad02d74..575b525f283e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -1215,10 +1215,8 @@ dont-distribute-packages:
  - dhall-recursive-adt
  - dhall-secret
  - dia-functions
- - diagrams-haddock
  - diagrams-html5
  - diagrams-input
- - diagrams-pandoc
  - diagrams-reflex
  - diagrams-wx
  - dialog
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8dcbce80d008..63933caaeca9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -81707,8 +81707,6 @@ self: {
        ];
        description = "hint-based build service for the diagrams graphics EDSL";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "diagrams-cairo" = callPackage
@@ -81898,7 +81896,6 @@ self: {
        ];
        description = "Preprocessor for embedding diagrams in Haddock documentation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "diagrams-haddock";
      }) {};
 
@@ -82020,7 +82017,6 @@ self: {
        ];
        description = "A Pandoc filter to express diagrams inline using the Haskell EDSL _Diagrams_";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "diagrams-pandoc";
      }) {};
 
diff --git a/pkgs/development/haskell-modules/patches/diagrams-builder-fix-ps.patch b/pkgs/development/haskell-modules/patches/diagrams-builder-fix-ps.patch
new file mode 100644
index 000000000000..c5c41562483f
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/diagrams-builder-fix-ps.patch
@@ -0,0 +1,113 @@
+From 17645bc8ef0328c68275ece2747b93677239f81b Mon Sep 17 00:00:00 2001
+From: Berk Ozkutuk <ozkutuk@protonmail.com>
+Date: Mon, 26 Jun 2023 03:21:27 +0200
+Subject: [PATCH] Fix PS backend and support GHC 9.4 for all flags
+
+Fix Postscript backend
+
+- Relax upper bound on diagrams-postscript
+- Fix broken file writing logic
+
+Relax some bounds for GHC 9.4
+
+Allow `lens == 5.2` for all backends
+Allow `base-orphans == 0.9`
+---
+ diagrams-builder.cabal           | 13 +++++++------
+ src/tools/diagrams-builder-ps.hs | 16 +++++++++++++++-
+ 2 files changed, 22 insertions(+), 7 deletions(-)
+
+diff --git a/diagrams-builder.cabal b/diagrams-builder.cabal
+index 189398a..10eae0c 100644
+--- a/diagrams-builder.cabal
++++ b/diagrams-builder.cabal
+@@ -49,7 +49,7 @@ library
+                        Diagrams.Builder.Modules
+                        Diagrams.Builder.CmdLine
+-  build-depends:       base >= 4.10 && < 4.17,
+-                       base-orphans >= 0.3 && < 0.9,
++  build-depends:       base >= 4.10 && < 4.18,
++                       base-orphans >= 0.3 && < 0.10,
+                        mtl >= 2.1 && < 2.3,
+                        diagrams-lib >= 1.4 && < 1.5,
+                        hint >= 0.4 && < 0.10,
+@@ -118,7 +118,7 @@ executable diagrams-builder-cairo
+                        diagrams-lib >= 1.4 && < 1.5,
+                        diagrams-cairo >= 1.4 && < 1.5,
+                        cmdargs >= 0.6 && < 0.11,
+-                       lens >= 4.0 && < 5.2
++                       lens >= 4.0 && < 5.3
+ 
+ executable diagrams-builder-svg
+   main-is:             diagrams-builder-svg.hs
+@@ -157,9 +157,10 @@ executable diagrams-builder-ps
+                        directory,
+                        diagrams-builder,
+                        diagrams-lib >= 1.4 && < 1.5,
+-                       diagrams-postscript >= 1.4 && < 1.5,
++                       diagrams-postscript >= 1.4 && < 1.6,
+                        cmdargs >= 0.6 && < 0.11,
+-                       lens >= 3.8 && < 5.2
++                       lens >= 3.8 && < 5.3,
++                       bytestring >= 0.9.2 && < 0.12
+ 
+ executable diagrams-builder-rasterific
+   main-is:             diagrams-builder-rasterific.hs
+@@ -179,7 +180,7 @@ executable diagrams-builder-rasterific
+                        diagrams-lib >= 1.4 && < 1.5,
+                        diagrams-rasterific >= 1.4 && < 1.5,
+                        cmdargs >= 0.6 && < 0.11,
+-                       lens >= 3.8 && < 5.2,
++                       lens >= 3.8 && < 5.3,
+                        JuicyPixels >= 3.1.5 && < 3.4
+ 
+ executable diagrams-builder-pgf
+@@ -201,5 +202,5 @@ executable diagrams-builder-pgf
+                        diagrams-pgf >= 1.4 && < 1.5,
+                        bytestring >= 0.10.2 && < 0.12,
+                        cmdargs >= 0.6 && < 0.11,
+-                       lens >= 3.8 && < 5.2,
++                       lens >= 3.8 && < 5.3,
+                        texrunner
+diff --git a/src/tools/diagrams-builder-ps.hs b/src/tools/diagrams-builder-ps.hs
+index a852a64..cb892d0 100644
+--- a/src/tools/diagrams-builder-ps.hs
++++ b/src/tools/diagrams-builder-ps.hs
+@@ -1,11 +1,14 @@
+ {-# LANGUAGE DeriveDataTypeable #-}
+ {-# LANGUAGE RecordWildCards    #-}
++{-# LANGUAGE CPP                #-}
+ 
+ module Main where
+ 
++import qualified Data.ByteString.Builder     as B
+ import           System.Directory            (copyFile,
+                                               createDirectoryIfMissing)
+ import qualified System.FilePath             as FP
++import qualified System.IO                   as IO
+ 
+ import           System.Console.CmdArgs
+ 
+@@ -37,10 +40,21 @@ compileExample (Build{..}) = do
+     InterpErr ierr  -> putStrLn ("Error while compiling " ++ srcFile) >>
+                        putStrLn (ppInterpError ierr)
+     Skipped hash    -> copyFile (mkFile (hashToHexStr hash)) outFile
+-    OK hash act     -> do act >> copyFile (mkFile (hashToHexStr hash)) outFile
++    OK hash builder -> do
++      let cached = mkFile (hashToHexStr hash)
++      writeBuilder cached builder
++      copyFile cached outFile
+  where
+    mkFile base = dir FP.</> base FP.<.> "eps"
+ 
++writeBuilder :: FilePath -> B.Builder -> IO ()
++#if MIN_VERSION_bytestring(0,11,2)
++writeBuilder fp b = B.writeFile fp b
++#else
++writeBuilder fp b = IO.withBinaryFile fp IO.WriteMode (`B.hPutBuilder` b)
++#endif
++{-# INLINE writeBuilder #-}
++
+ build :: Build
+ build =
+   defaultBuildOpts
