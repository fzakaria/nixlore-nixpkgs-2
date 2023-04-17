From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsd2dsl: 0.5.4 -> 0.5.6
Date: Mon, 17 Apr 2023 12:32:07 +0000
Message-ID: <226634.patch.3c3d35dbe6f9@nixpkgs.nixlore.dev>
In-Reply-To: <226634@nixpkgs.nixlore.dev>
References: <226634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226634/commits/3c3d35dbe6f9cd560ff6a779f4e8afbbc67a77d9
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lsd2dsl/default.nix | 46 ++++++++++++++++------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/lsd2dsl/default.nix b/pkgs/applications/misc/lsd2dsl/default.nix
index b46c6ea2afa3..c9682e51ceec 100644
--- a/pkgs/applications/misc/lsd2dsl/default.nix
+++ b/pkgs/applications/misc/lsd2dsl/default.nix
@@ -1,21 +1,45 @@
-{ lib, stdenv, mkDerivation, fetchFromGitHub
-, makeDesktopItem, copyDesktopItems, cmake
-, boost, libvorbis, libsndfile, minizip, gtest, qtwebkit }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, copyDesktopItems
+, boost
+, gtest
+, libvorbis
+, libsndfile
+, minizip
+, withGUI ? true
+, qtwebengine ? null
+, wrapQtAppsHook ? null
+, makeDesktopItem
+}:
 
-mkDerivation rec {
+assert withGUI -> qtwebengine != null && wrapQtAppsHook != null;
+
+stdenv.mkDerivation rec {
   pname = "lsd2dsl";
-  version = "0.5.4";
+  version = "0.5.6";
 
   src = fetchFromGitHub {
     owner = "nongeneric";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-PLgfsVVrNBTxI4J0ukEOFRoBkbmB55/sLNn5KyiHeAc=";
+    hash = "sha256-lzw4WwCguPVStdf2gbphPVqBABfALSCrv/RasbKHhkI=";
   };
 
-  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.isLinux copyDesktopItems;
+  nativeBuildInputs = [ cmake ]
+    ++ lib.optional stdenv.isLinux copyDesktopItems
+    ++ lib.optional withGUI wrapQtAppsHook;
+
+  buildInputs = [
+    boost
+    libvorbis
+    libsndfile
+    minizip
+    gtest
+  ] ++ lib.optional withGUI qtwebengine;
 
-  buildInputs = [ boost libvorbis libsndfile minizip gtest qtwebkit ];
+  dontWrapQtApps = true;
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=missing-braces";
 
@@ -34,10 +58,8 @@ mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://rcebits.com/lsd2dsl/";
-    description = "Lingvo dictionaries decompiler";
-    longDescription = ''
-      A decompiler for ABBYY Lingvo’s proprietary dictionaries.
-    '';
+    downloadPage = "https://github.com/nongeneric/lsd2dsl/releases";
+    description = "Decompiler for ABBYY Lingvo’s and Duden proprietary dictionaries";
     license = licenses.mit;
     maintainers = with maintainers; [ sikmir ];
     platforms = platforms.unix;
