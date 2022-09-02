From: "Lorenz Leutgeb" <lorenz@falsum.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: fix gobject-introspection
Date: Fri, 02 Sep 2022 20:01:16 +0000
Message-ID: <189505.patch.3a1054bfd9c4@nixpkgs.nixlore.dev>
In-Reply-To: <189505@nixpkgs.nixlore.dev>
References: <189505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189505/commits/3a1054bfd9c472c94587e88bc53985e8a198bbcd
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to fix #188846 by doing the same as in #188350
---
 pkgs/applications/misc/ulauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
index 63a8b485df53..491dd28435a9 100644
--- a/pkgs/applications/misc/ulauncher/default.nix
+++ b/pkgs/applications/misc/ulauncher/default.nix
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = with python3Packages; [
     distutils_extra
+    gobject-introspection
     intltool
     wrapGAppsHook
     gdk-pixbuf
@@ -40,7 +41,6 @@ python3Packages.buildPythonApplication rec {
     gdk-pixbuf
     glib
     gnome.adwaita-icon-theme
-    gobject-introspection
     gtk3
     keybinder3
     libappindicator
