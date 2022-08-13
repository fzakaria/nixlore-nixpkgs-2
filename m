From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove remaining uses of cxxStandard
Date: Sat, 13 Aug 2022 20:04:29 +0000
Message-ID: <186490.patch.6e836106570c@nixpkgs.nixlore.dev>
In-Reply-To: <186490@nixpkgs.nixlore.dev>
References: <186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186490/commits/6e836106570c0bad82ceb947eed7b56d1781d0b9
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix                 | 1 -
 .../instant-messengers/telegram/tdesktop/default.nix        | 4 +---
 pkgs/top-level/python-packages.nix                          | 6 +-----
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index a336e048d1e4..8b6603ac375b 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -72,7 +72,6 @@ let
     abseil-cpp = (abseil-cpp.override {
       # abseil-cpp should use the same compiler
       inherit stdenv;
-      cxxStandard = "20";
     }).overrideAttrs (_: {
       # https://github.com/NixOS/nixpkgs/issues/130963
       NIX_LDFLAGS = optionalString stdenv.isDarwin "-lc++abi";
diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index a820e4e01505..bfb4e3166b0c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -64,9 +64,7 @@
 
 let
   tg_owt = callPackage ./tg_owt.nix {
-    abseil-cpp = abseil-cpp.override {
-      cxxStandard = "17";
-    };
+    inherit abseil-cpp;
   };
   # Aarch64 default gcc9 will cause ICE. For reference #108305
   env = if stdenv.isAarch64 then gcc10Stdenv else stdenv;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f3727d3dbdf..a2d17dc60e6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2759,11 +2759,7 @@ in {
 
   dm-sonnet = callPackage ../development/python-modules/dm-sonnet { };
 
-  dm-tree = callPackage ../development/python-modules/dm-tree {
-    abseil-cpp = pkgs.abseil-cpp.override {
-      cxxStandard = "14";
-    };
-  };
+  dm-tree = callPackage ../development/python-modules/dm-tree { };
 
   dnachisel = callPackage ../development/python-modules/dnachisel { };
 
