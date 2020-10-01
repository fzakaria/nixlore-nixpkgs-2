From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Remove references from emacs.pdmp
Date: Thu, 01 Oct 2020 07:55:44 +0000
Message-ID: <99239.patch.8e13d34944cf@nixpkgs.nixlore.dev>
In-Reply-To: <99239@nixpkgs.nixlore.dev>
References: <99239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99239/commits/8e13d34944cfc70d17e246d1cbe878611fa93451
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the Emacs closure size from 1324 MiB to 424 MiB.

Fixes #98755.
---
 pkgs/applications/editors/emacs/generic.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index f2904f3e012b..cc6b3d325f42 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -11,7 +11,7 @@
 , libtiff, librsvg, gconf, libxml2, imagemagick, gnutls, libselinux
 , alsaLib, cairo, acl, gpm, AppKit, GSS, ImageIO, m17n_lib, libotf
 , jansson, harfbuzz
-, libgccjit, targetPlatform, makeWrapper # native-comp params
+, libgccjit, targetPlatform, makeWrapper, nukeReferences # native-comp params
 , systemd ? null
 , withX ? !stdenv.isDarwin
 , withNS ? stdenv.isDarwin
@@ -91,7 +91,7 @@ in stdenv.mkDerivation {
 
   LIBRARY_PATH = if nativeComp then "${lib.getLib stdenv.cc.libc}/lib" else "";
 
-  nativeBuildInputs = [ pkgconfig makeWrapper ]
+  nativeBuildInputs = [ pkgconfig makeWrapper nukeReferences ]
     ++ lib.optionals srcRepo [ autoreconfHook texinfo ]
     ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
 
@@ -140,6 +140,9 @@ in stdenv.mkDerivation {
 
     rm -rf $out/var
     rm -rf $siteVersionDir
+
+    nuke-refs $out/libexec/emacs/*/*/emacs.pdmp
+
   '' + lib.optionalString withCsrc ''
     for srcdir in src lisp lwlib ; do
       dstdir=$siteVersionDir/$srcdir
