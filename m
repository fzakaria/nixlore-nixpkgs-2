From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Moved gobject-introspection to nativeBuildInputs
Date: Sat, 03 Sep 2022 13:51:41 +0000
Message-ID: <189605.patch.a7e205d655c5@nixpkgs.nixlore.dev>
In-Reply-To: <189605@nixpkgs.nixlore.dev>
References: <189605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189605/commits/a7e205d655c592cd5b224af8c872c1dd43b758b5
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/wpgtk/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
index 212208907c7a..4de5d47c91f6 100644
--- a/pkgs/tools/X11/wpgtk/default.nix
+++ b/pkgs/tools/X11/wpgtk/default.nix
@@ -1,5 +1,5 @@
 { lib, python3Packages, fetchFromGitHub, libxslt,
-  gobject-introspection, gtk, wrapGAppsHook, gnome }:
+  gobject-introspection, gtk3, wrapGAppsHook, gnome }:
 
 python3Packages.buildPythonApplication rec {
   pname = "wpgtk";
@@ -12,10 +12,13 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-g3flxQNiNta+uL4t21Lhpij8b5yB78SJLGaFpTcm9fE=";
   };
 
+  nativeBuildInputs = [
+    gobject-introspection
+  ];
+
   buildInputs = [
     wrapGAppsHook
-    gtk
-    gobject-introspection
+    gtk3
     gnome.adwaita-icon-theme
     libxslt
   ];
