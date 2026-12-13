From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caja: 1.28.0 -> 1.28.1
Date: Sun, 13 Dec 2026 12:39:52 +0000
Message-ID: <601831.patch.90322955c1cf@nixpkgs.nixlore.dev>
In-Reply-To: <601831@nixpkgs.nixlore.dev>
References: <601831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601831/commits/90322955c1cfef86c7bdccc102b8588a27c18d0f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/caja/compare/v1.28.0...v1.28.1
---
 pkgs/by-name/ca/caja/package.nix | 34 +++++++++++++++++---------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/caja/package.nix b/pkgs/by-name/ca/caja/package.nix
index 475381dd62cc..4b82e35c4fce 100644
--- a/pkgs/by-name/ca/caja/package.nix
+++ b/pkgs/by-name/ca/caja/package.nix
@@ -1,8 +1,12 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  gobject-introspection,
+  gtk-doc,
+  mate-common,
   pkg-config,
   gettext,
   gtk-layer-shell,
@@ -20,27 +24,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "caja";
-  version = "1.28.0";
+  version = "1.28.1";
   outputs = [
     "out"
     "man"
   ];
 
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/caja-${finalAttrs.version}.tar.xz";
-    sha256 = "HjAUzhRVgX7C73TQnv37aDXYo3LtmhbvtZGe97ghlXo=";
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "caja";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-8dK4PP1iAMFppHnDoJlb3j9dKwGSQDWxEtaC6oVgc+s=";
   };
 
-  patches = [
-    # wayland: ensure windows can be moved if compositor is using CSD
-    # https://github.com/mate-desktop/caja/pull/1787
-    (fetchpatch {
-      url = "https://github.com/mate-desktop/caja/commit/b0fb727c62ef9f45865d5d7974df7b79bcf0d133.patch";
-      hash = "sha256-2QAXveJnrPPyFSBST6wQcXz9PRsJVdt4iSYy0gubDAs=";
-    })
-  ];
-
   nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    gobject-introspection
+    gtk-doc
+    mate-common # mate-common.m4 macros
     pkg-config
     gettext
     wrapGAppsHook3
@@ -63,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
-    url = "https://github.com/mate-desktop/caja";
     odd-unstable = true;
     rev-prefix = "v";
   };
