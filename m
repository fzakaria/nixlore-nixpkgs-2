From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_12/13]_libxslt:_1.1.34_=E2=86=92_1.1.35?=
Date: Sun, 20 Feb 2022 14:41:57 +0000
Message-ID: <161071.patch.2982bcbcbc87@nixpkgs.nixlore.dev>
In-Reply-To: <161071@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071/commits/2982bcbcbc87e51a3d59e24004912968e9cf6b7f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mail.gnome.org/archives/xslt/2022-February/msg00003.html
---
 pkgs/development/libraries/libxslt/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 49d523960108..b12d084e250c 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -1,12 +1,12 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , pkg-config
 , libxml2
 , findXMLCatalogs
 , gettext
 , python
+, ncurses
 , libgcrypt
 , cryptoSupport ? false
 , pythonSupport ? stdenv.buildPlatform == stdenv.hostPlatform
@@ -15,24 +15,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libxslt";
-  version = "1.1.34";
+  version = "1.1.35";
 
   outputs = [ "bin" "dev" "out" "man" "doc" ] ++ lib.optional pythonSupport "py";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "KMR9szq02u+mIy8xzLPGUmDIJRUeyG7EYTVSR/P1aCQ=";
+    sha256 = "gkfzPpqHLGrIWapFAYvExNALl+L+rJ7rwQyTzh803Xk=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Fixes use-after-free in xsltApplyTemplates
-      name = "CVE-2021-30560.patch";
-      url = "https://gitlab.gnome.org/GNOME/libxslt/-/commit/50f9c9cd3b7dfe9b3c8c795247752d1fdcadcac8.patch";
-      hash = "sha256-XJD9SBo8xzztQQ6g13h4IzID7HV7u3xWSQdb2rVCJBQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
   ];
@@ -44,6 +35,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals pythonSupport [
     libxml2.py
     python
+    ncurses
   ] ++ lib.optionals cryptoSupport [
     libgcrypt
   ];
