From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] umockdev: add bash for the wrapper shebang, enable structuredAttrs
Date: Sun, 13 Dec 2026 20:14:09 +0000
Message-ID: <601993.patch.a1ed87adfcf2@nixpkgs.nixlore.dev>
In-Reply-To: <601993@nixpkgs.nixlore.dev>
References: <601993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601993/commits/a1ed87adfcf2a254e0a2fc202c68ec7140d51fab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umockdev/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index c7a1357dbddc..53f760cc3fe4 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  bashNonInteractive,
   docbook-xsl-nons,
   fetchurl,
   glib,
@@ -63,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of bin/umockdev-wrapper
     glib
     systemdMinimal
     libpcap
@@ -79,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   mesonFlags = [
     "-Dgtk_doc=true"
