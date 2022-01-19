From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] haskellPackages.hnix: drop obsolete patch
Date: Wed, 19 Jan 2022 01:43:37 +0000
Message-ID: <155548.patch.b2f63fbd6fc9@nixpkgs.nixlore.dev>
In-Reply-To: <155548@nixpkgs.nixlore.dev>
References: <155548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155548/commits/b2f63fbd6fc99916f50a18cece4bee01da7628ef
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  4 ++--
 .../haskell-modules/patches/hnix.patch        | 24 -------------------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/hnix.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 010ddc8293d4..e4dc26dece49 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -182,7 +182,7 @@ self: super: {
   digit = doJailbreak super.digit;
 
   # hnix.patch needed until the next release is bumped
-  hnix = appendPatch ./patches/hnix.patch (generateOptparseApplicativeCompletion "hnix"
+  hnix = generateOptparseApplicativeCompletion "hnix"
     (overrideCabal (drv: {
       # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
       doCheck = false;
@@ -190,7 +190,7 @@ self: super: {
       # needs newer version of relude and semialign than stackage has
       relude = self.relude_1_0_0_1;
       semialign = self.semialign_1_2_0_1;
-    })));
+    }));
 
   # Fails for non-obvious reasons while attempting to use doctest.
   focuslist = dontCheck super.focuslist;
diff --git a/pkgs/development/haskell-modules/patches/hnix.patch b/pkgs/development/haskell-modules/patches/hnix.patch
deleted file mode 100644
index 25373db15acc..000000000000
--- a/pkgs/development/haskell-modules/patches/hnix.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 06b12ab8a733d4de2a39060ba29c06e4ec1c1187 Mon Sep 17 00:00:00 2001
-From: Anton Latukha <anton.latukha@gmail.com>
-Date: Sun, 16 Jan 2022 18:16:50 +0200
-Subject: [PATCH] fix aeson <2 support
-
----
- src/Nix/Json.hs | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/src/Nix/Json.hs b/src/Nix/Json.hs
-index 3fe05269..329899e4 100644
---- a/src/Nix/Json.hs
-+++ b/src/Nix/Json.hs
-@@ -9,6 +9,8 @@ import qualified Data.Text.Lazy.Encoding       as TL
- #if MIN_VERSION_aeson(2,0,0)
- import qualified Data.Aeson.Key                as AKM
- import qualified Data.Aeson.KeyMap             as AKM
-+#else
-+import           Nix.Expr.Types
- #endif
- import qualified Data.Vector                   as V
- import           Nix.Atoms
--- 
-2.34.1
