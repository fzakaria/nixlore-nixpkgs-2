From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] goffice: Allow building from VCS
Date: Mon, 07 Nov 2022 19:05:02 +0000
Message-ID: <200071.patch.2663d5e99aed@nixpkgs.nixlore.dev>
In-Reply-To: <200071@nixpkgs.nixlore.dev>
References: <200071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200071/commits/2663d5e99aeded613b99101971357e209cfbc25f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are going to need to apply a patch to `configure.ac` so had to add `autoreconfHook`.
While at it, formatted the expression.
---
 .../development/libraries/goffice/default.nix | 48 +++++++++++++++++--
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/goffice/default.nix b/pkgs/development/libraries/goffice/default.nix
index 9e2585d7ee03..883f59b7dd2e 100644
--- a/pkgs/development/libraries/goffice/default.nix
+++ b/pkgs/development/libraries/goffice/default.nix
@@ -1,5 +1,23 @@
-{ fetchurl, lib, stdenv, pkg-config, intltool, glib, gtk3, lasem
-, libgsf, libxml2, libxslt, cairo, pango, librsvg, gnome }:
+{ stdenv
+, lib
+, fetchurl
+, pkg-config
+, intltool
+, autoreconfHook
+, gtk-doc
+, docbook-xsl-nons
+, docbook_xml_dtd_45
+, glib
+, gtk3
+, lasem
+, libgsf
+, libxml2
+, libxslt
+, cairo
+, pango
+, librsvg
+, gnome
+}:
 
 stdenv.mkDerivation rec {
   pname = "goffice";
@@ -12,13 +30,33 @@ stdenv.mkDerivation rec {
     sha256 = "J/1YeW+qHNTMASDDTqhTFaCJHscfVbxnk8FOzxaKP1c=";
   };
 
-  nativeBuildInputs = [ pkg-config intltool ];
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    autoreconfHook
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_45
+  ];
 
   propagatedBuildInputs = [
-    glib gtk3 libxml2 cairo pango libgsf lasem
+    glib
+    gtk3
+    libxml2
+    cairo
+    pango
+    libgsf
+    lasem
+  ];
+
+  buildInputs = [
+    libxslt
+    librsvg
   ];
 
-  buildInputs = [ libxslt librsvg ];
+  configureFlags = [
+    "--enable-gtk-doc"
+  ];
 
   enableParallelBuilding = true;
   doCheck = !stdenv.hostPlatform.isPower64;
