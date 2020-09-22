From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] materia-theme: format with nix-format
Date: Tue, 22 Sep 2020 01:01:52 +0000
Message-ID: <98434.patch.066412597a0c@nixpkgs.nixlore.dev>
In-Reply-To: <98434@nixpkgs.nixlore.dev>
References: <98434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98434/commits/066412597a0c49ce0a77f47a9352420a09c80d59
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/materia-theme/default.nix | 31 +++++++++++++++++-----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
index a93c242d2daf..6e658330e59a 100644
--- a/pkgs/data/themes/materia-theme/default.nix
+++ b/pkgs/data/themes/materia-theme/default.nix
@@ -1,4 +1,13 @@
-{ stdenv, fetchFromGitHub, gnome3, glib, libxml2, gtk-engine-murrine, gdk-pixbuf, librsvg, bc }:
+{ stdenv
+, fetchFromGitHub
+, gnome3
+, glib
+, libxml2
+, gtk-engine-murrine
+, gdk-pixbuf
+, librsvg
+, bc
+}:
 
 stdenv.mkDerivation rec {
   pname = "materia-theme";
@@ -11,11 +20,21 @@ stdenv.mkDerivation rec {
     sha256 = "07vbql1y9jfd0m34lw1674cfr6217dzg3irk0450kny8sjrrj6dx";
   };
 
-  nativeBuildInputs = [ glib libxml2 bc ];
-
-  buildInputs = [ gnome3.gnome-themes-extra gdk-pixbuf librsvg ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+  nativeBuildInputs = [
+    glib
+    libxml2
+    bc
+  ];
+
+  buildInputs = [
+    gnome3.gnome-themes-extra
+    gdk-pixbuf
+    librsvg
+  ];
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
 
   dontBuild = true;
 
