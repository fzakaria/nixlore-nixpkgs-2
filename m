From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! qtkeychain: 0.9.1 -> 0.12.0
Date: Mon, 02 Aug 2021 21:12:00 +0000
Message-ID: <132457.patch.e6a3b8597ac9@nixpkgs.nixlore.dev>
In-Reply-To: <132457@nixpkgs.nixlore.dev>
References: <132457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132457/commits/e6a3b8597ac9a8368f83df3498e7336463db59b1
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtkeychain/default.nix | 10 ++++------
 pkgs/top-level/qt5-packages.nix                   |  4 +++-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
index 22bb7f88dc0f..0d3528e92f8a 100644
--- a/pkgs/development/libraries/qtkeychain/default.nix
+++ b/pkgs/development/libraries/qtkeychain/default.nix
@@ -1,10 +1,8 @@
 { lib, stdenv, fetchFromGitHub, cmake, pkg-config, qtbase, qttools
-, darwin ? null
+, CoreFoundation, Security
 , libsecret
 }:
 
-assert stdenv.isDarwin -> darwin != null;
-
 stdenv.mkDerivation rec {
   pname = "qtkeychain";
   version = "0.12.0";            # verify after nix-build with `grep -R "set(PACKAGE_VERSION " result/`
@@ -18,7 +16,7 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  patches = lib.optional stdenv.isDarwin ./0002-Fix-install-name-Darwin.patch;
+  patches = [ ./0002-Fix-install-name-Darwin.patch ];
 
   cmakeFlags = [ "-DQT_TRANSLATIONS_DIR=share/qt/translations" ];
 
@@ -28,9 +26,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals (!stdenv.isDarwin) [ libsecret ]
     ++ [ qtbase qttools ]
-    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    ++ lib.optionals stdenv.isDarwin [
       CoreFoundation Security
-    ])
+    ]
   ;
 
   meta = {
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 2468577d8ffa..f8cc057b51b0 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -182,7 +182,9 @@ in (kdeFrameworks // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
 
   qtinstaller = callPackage ../development/libraries/qtinstaller { };
 
-  qtkeychain = callPackage ../development/libraries/qtkeychain { };
+  qtkeychain = callPackage ../development/libraries/qtkeychain {
+    inherit (pkgs.darwin) CoreFoundation Security;
+  };
 
   qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
 
