From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_078/100]_gcr=5F4:_3.90.0_=E2=86=92_3.92.0?=
Date: Sat, 23 Jul 2022 17:39:15 +0000
Message-ID: <182618.patch.41d0d25025b8@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/41d0d25025b831d02f9bb5feeed932dac87e3fd2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gcr/-/compare/3.90.0...3.92.0

Removes UI libraries, GTK 4 only used for cert viewer tool.
Let’s move it to a separate output.

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/gcr/4.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
index 0346c20f1211..f452d00b40d4 100644
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -10,14 +10,13 @@
 , glib
 , libgcrypt
 , libtasn1
-, gtk3
 , gtk4
 , pango
 , libsecret
 , openssh
 , systemd
 , gobject-introspection
-, wrapGAppsHook
+, wrapGAppsHook4
 , vala
 , gi-docgen
 , gnome
@@ -27,13 +26,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gcr";
-  version = "3.90.0";
+  version = "3.92.0";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "bin" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "5ZB0nsh2A38LDimVDCyyCIEnDAX0fsUmlSCog9iTSE4=";
+    sha256 = "iWq/jh2w9A6ygHPzZPNqcjhayKv4zRNisQFul3If9Rg=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +42,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     gi-docgen
-    wrapGAppsHook
+    wrapGAppsHook4
     vala
     gi-docgen
     shared-mime-info
@@ -57,12 +56,11 @@ stdenv.mkDerivation rec {
     libsecret
     openssh
     systemd
+    gtk4
   ];
 
   propagatedBuildInputs = [
     glib
-    gtk3
-    gtk4
     p11-kit
   ];
 
