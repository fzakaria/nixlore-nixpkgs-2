From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snes9x: fix cross-compilation
Date: Tue, 19 Apr 2022 22:32:34 +0000
Message-ID: <169366.patch.d30e9aabf499@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366/commits/d30e9aabf499077d4cc7b61c0aad4eb337266e8b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done by importing an old patch from Gentoo's Portage, and also
rebuilding the `configure` script by using `autoreconfHook`
---
 .../applications/emulators/snes9x/default.nix | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/emulators/snes9x/default.nix b/pkgs/applications/emulators/snes9x/default.nix
index f8a315b7753f..779e4dab3b3d 100644
--- a/pkgs/applications/emulators/snes9x/default.nix
+++ b/pkgs/applications/emulators/snes9x/default.nix
@@ -1,7 +1,9 @@
 { lib
 , stdenv
 , alsa-lib
+, autoreconfHook
 , fetchFromGitHub
+, fetchpatch
 , gtkmm3
 , libepoxy
 , libpng
@@ -37,9 +39,21 @@ stdenv.mkDerivation rec {
     sha256 = "1kay7aj30x0vn8rkylspdycydrzsc0aidjbs0dd238hr5hid723b";
   };
 
+  patches = [
+    # Fix cross-compilation, otherwise it fails to detect host compiler features
+    # Doesn't affect non CC builds
+    (fetchpatch {
+      url = "https://mirror.its.dal.ca/gentoo-portage/games-emulation/snes9x/files/snes9x-1.53-cross-compile.patch";
+      sha256 = "sha256-ZCmnprimz8PtDIXkB1dYD0oura9icW81yKvJ4coKaDg=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
   ]
+  ++ lib.optionals (!withGtk) [
+    autoreconfHook
+  ]
   ++ lib.optionals withGtk [
     meson
     ninja
@@ -71,8 +85,7 @@ stdenv.mkDerivation rec {
 
   configureFlags =
     lib.optional stdenv.hostPlatform.sse4_1Support "--enable-sse41"
-    ++ lib.optional stdenv.hostPlatform.avx2Support "--enable-avx2"
-    ++ lib.optional stdenv.hostPlatform.isAarch64 "--enable-neon";
+    ++ lib.optional stdenv.hostPlatform.avx2Support "--enable-avx2";
 
   installPhase = lib.optionalString (!withGtk) ''
     runHook preInstall
@@ -85,11 +98,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  preConfigure =
-    if withGtk then
-      "cd gtk"
-    else
-      "cd unix";
+  preAutoreconf = lib.optionalString (!withGtk) "cd unix";
+  preConfigure = lib.optionalString withGtk "cd gtk";
 
   enableParallelBuilding = true;
 
