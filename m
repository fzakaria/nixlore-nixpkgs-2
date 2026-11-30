From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kmscon: 10.1.2 -> 10.1.3-unstable-2026-12-12
Date: Mon, 30 Nov 2026 05:24:18 +0000
Message-ID: <595389.patch.6b5da2c9d57d@nixpkgs.nixlore.dev>
In-Reply-To: <595389@nixpkgs.nixlore.dev>
References: <595389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595389/commits/6b5da2c9d57d9ceef772be41be8529e872567baf
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 59 +++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 42ea8d1fd883..c09d7af38197 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -2,18 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   meson,
-  libtsm,
   systemdLibs,
   libxkbcommon,
   libdrm,
-  libGLU,
   libGL,
   freetype,
   fontconfig,
   zlib,
-  pango,
+  rustPlatform,
+  rustc,
   pkg-config,
   docbook_xsl,
   docbook_xml_dtd_42,
@@ -23,6 +21,7 @@
   libgbm,
   seatd,
   dbus,
+  pam,
   ninja,
   check,
   bash,
@@ -31,15 +30,42 @@
   nix-update-script,
   nixosTests,
 }:
+let
+  compilerName =
+    if stdenv.cc.isClang then
+      "clang"
+    else if stdenv.cc.isGNU then
+      "gcc"
+    else
+      "unknown";
+  ar =
+    stdenv.cc.bintools.targetPrefix
+    + {
+      "clang" = "llvm-ar";
+      "gcc" = "gcc-ar";
+      "unknown" = "ar";
+    }
+    ."${compilerName}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "10.1.2";
+  version = "10.1.3-unstable-2026-12-12";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-qW2g3Xh9DVe6kNs/vKp3AKsbsPUf4agJjDBgA78XT40=";
+    # tag = "v${finalAttrs.version}";
+    rev = "8f6af4273d01b77ca3b5b955118cd75bf2ea36ce";
+    hash = "sha256-y5XXc77IWSUbZVwwfreYki71xsVl6WduIGmaq9j2RvU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-qU//O4b4F790cP2Dtae72/0CP7I0ilgBYig7OdIHzD8=";
   };
 
   strictDeps = true;
@@ -50,19 +76,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libGLU
     libGL
     libdrm
-    libtsm
     libxkbcommon
     freetype
     fontconfig
     zlib
-    pango
     systemdLibs
     libgbm
     seatd
     dbus
+    pam
     check
     # Needed for autoPatchShebangs when strictDeps = true
     bash
@@ -78,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     ncurses
     zlib
+    rustc
   ];
 
   outputs = [
@@ -85,13 +110,21 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  mesonFlags = [ (lib.mesonEnable "libseat" true) ];
+  mesonFlags = [
+    (lib.mesonEnable "libseat" true)
+    (lib.mesonEnable "dracut" false)
+  ];
 
   env = {
     PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
-    DESTDIR = "/";
+    MESON_PACKAGE_CACHE_DIR = "${finalAttrs.cargoDeps}/source-registry-0";
   };
 
+  preConfigure = ''
+    export AR="${ar}"
+    export AR_FOR_BUILD="${ar}"
+  '';
+
   postPatch = ''
     patchShebangs scripts/terminfo
   '';
@@ -110,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "KMS/DRM based System Console";
     mainProgram = "kmscon";
     homepage = "https://www.freedesktop.org/wiki/Software/kmscon/";
-    changelog = "https://github.com/kmscon/kmscon/releases/tag/v${finalAttrs.version}";
+    # changelog = "https://github.com/kmscon/kmscon/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       lgpl21Plus
