From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rep-gtk: refactor
Date: Sun, 11 Jun 2023 00:23:21 +0000
Message-ID: <237132.patch.aa9b62582841@nixpkgs.nixlore.dev>
In-Reply-To: <237132@nixpkgs.nixlore.dev>
References: <237132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237132/commits/aa9b625828416bb4e285556fe1b6e79b27d4941a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now with strictDeps and gtk-x11!

(cherry picked from commit 6d9b33cd89cdbcd15c8fb3a93d4539a6135ba041)
---
 .../development/libraries/rep-gtk/default.nix | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/rep-gtk/default.nix b/pkgs/development/libraries/rep-gtk/default.nix
index 433da05d088f..4d8cfc0a7699 100644
--- a/pkgs/development/libraries/rep-gtk/default.nix
+++ b/pkgs/development/libraries/rep-gtk/default.nix
@@ -2,39 +2,43 @@
 , stdenv
 , fetchurl
 , autoreconfHook
-, gtk2
+, gtk2-x11
 , librep
 , pkg-config
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rep-gtk";
   version = "0.90.8.3";
 
   src = fetchurl {
-    url = "https://download.tuxfamily.org/librep/${pname}/${pname}_${version}.tar.xz";
-    sha256 = "0hgkkywm8zczir3lqr727bn7ybgg71x9cwj1av8fykkr8pdpard9";
+    url = "https://download.tuxfamily.org/librep/rep-gtk/rep-gtk_${finalAttrs.version}.tar.xz";
+    hash = "sha256-qWV120V5Tu/QVkFylno47y1/7DriZExHjp99VLmf80E=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    librep
   ];
+
   buildInputs = [
-    gtk2
+    gtk2-x11
     librep
   ];
 
+  strictDeps = true;
+
   patchPhase = ''
     sed -e 's|installdir=$(repexecdir)|installdir=$(libdir)/rep|g' -i Makefile.in
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://sawfish.tuxfamily.org";
     description = "GTK bindings for librep";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
-}
+})
 # TODO: investigate fetchFromGithub
