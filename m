From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_061/100]_gnome-builder:_43.alpha0_=E2=86=92_43.alpha1?=
Date: Thu, 08 Sep 2022 00:04:54 +0000
Message-ID: <190218.patch.0cbbb48b91b1@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/0cbbb48b91b1993b183d745a00e0414c40c66922
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-builder/-/compare/43.alpha0...43.alpha1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/editors/gnome-builder/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index aa7096a49bc2..65f9c3932d7d 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -3,6 +3,7 @@
 , ctags
 , cmark
 , desktop-file-utils
+, editorconfig-core-c
 , fetchurl
 , flatpak
 , gnome
@@ -24,7 +25,6 @@
 , ninja
 , ostree
 , d-spy
-, pcre
 , pcre2
 , pkg-config
 , python3
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-builder";
-  version = "43.alpha0";
+  version = "43.alpha1";
 
   outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "SSjohWD2mn6riFR8CBeHzadbzi85XMWivgj4K8b5ujY=";
+    sha256 = "gzf93kAfLM5ehYYbby79XWdTyuReAiqH80V5kPp8JDY=";
   };
 
   patches = [
@@ -78,6 +78,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ctags
     cmark
+    editorconfig-core-c
     flatpak
     libgit2-glib
     libpeas
@@ -94,7 +95,6 @@ stdenv.mkDerivation rec {
     libxml2
     ostree
     d-spy
-    pcre
     pcre2
     python3
     sysprof
@@ -122,7 +122,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postPatch = ''
-    # Drop after https://gitlab.gnome.org/GNOME/gnome-builder/-/merge_requests/609
     patchShebangs build-aux/meson/post_install.py
     substituteInPlace build-aux/meson/post_install.py \
       --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
