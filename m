From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cleanup
Date: Sun, 19 Feb 2023 01:54:42 +0000
Message-ID: <217060.patch.44efa7c94cbc@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/44efa7c94cbc0b8e029ecde76c9ebf37fc755bb5
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/gnome-feeds/default.nix  | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
index 4461a744462c..abb519b8832e 100644
--- a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
+++ b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
@@ -1,5 +1,4 @@
 { lib
-, callPackage
 
 , fetchFromGitLab
 
@@ -14,9 +13,7 @@
 , glib
 , glib-networking
 , gtk4
-, libhandy
 , libadwaita
-, webkitgtk
 , webkitgtk_5_0
 , python3
 }:
@@ -36,9 +33,9 @@ python3.pkgs.buildPythonApplication rec {
   format = "other";
 
   nativeBuildInputs = [
-    # appstream
-    glib # for glib-compile-schemas
+    appstream
     blueprint-compiler
+    glib # for glib-compile-schemas
     gobject-introspection
     meson
     ninja
@@ -47,17 +44,17 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    gtk4
-    libadwaita
     glib
     glib-networking
+    gtk4
+    libadwaita
     webkitgtk_5_0
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
-    python-dateutil
     humanize
+    python-dateutil
     python-magic
     pillow
     pygments
