From: "dkabot" <1316469+dkabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.arc-menu: rename to gnomeExtensions.arcmenu The upstream has been changed to a different repository with this name.
Date: Sun, 14 Feb 2021 13:02:46 +0000
Message-ID: <113117.patch.e1fc0f5e384a@nixpkgs.nixlore.dev>
In-Reply-To: <113117@nixpkgs.nixlore.dev>
References: <113117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113117/commits/e1fc0f5e384a6da9e42a4ba701959def22a170ff
X-GitHub-Login: dkabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/arc-menu/default.nix   | 35 -------------------
 .../extensions/arc-menu/fix_gmenu.patch       | 11 ------
 .../gnome-3/extensions/arcmenu/default.nix    | 35 +++++++++++++++++++
 .../extensions/arcmenu/fix_gmenu.patch        | 11 ++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 5 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-3/extensions/arc-menu/default.nix
 delete mode 100644 pkgs/desktops/gnome-3/extensions/arc-menu/fix_gmenu.patch
 create mode 100644 pkgs/desktops/gnome-3/extensions/arcmenu/default.nix
 create mode 100644 pkgs/desktops/gnome-3/extensions/arcmenu/fix_gmenu.patch

diff --git a/pkgs/desktops/gnome-3/extensions/arc-menu/default.nix b/pkgs/desktops/gnome-3/extensions/arc-menu/default.nix
deleted file mode 100644
index ed55bb3d058f..000000000000
--- a/pkgs/desktops/gnome-3/extensions/arc-menu/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, glib, gettext, substituteAll, gnome-menus }:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-arc-menu";
-  version = "5";
-
-  src = fetchFromGitLab {
-    owner = "arcmenu";
-    repo = "ArcMenu";
-    rev = "v${version}";
-    sha256 = "1w4avvnp08l7lkf76vc7wvfn1cd81l4r4dhz8qnai49rvrjgqcg3";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix_gmenu.patch;
-      gmenu_path = "${gnome-menus}/lib/girepository-1.0";
-    })
-  ];
-
-  buildInputs = [
-    glib gettext
-  ];
-
-  makeFlags = [ "INSTALLBASE=${placeholder "out"}/share/gnome-shell/extensions" ];
-
-  uuid = "arcmenu@arcmenu.com";
-
-  meta = with lib; {
-    description = "Application menu for GNOME Shell, designed to provide a more traditional user experience and workflow.";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ dkabot ];
-    homepage = "https://gitlab.com/arcmenu/ArcMenu";
-  };
-}
diff --git a/pkgs/desktops/gnome-3/extensions/arc-menu/fix_gmenu.patch b/pkgs/desktops/gnome-3/extensions/arc-menu/fix_gmenu.patch
deleted file mode 100644
index 5d8584f52a6a..000000000000
--- a/pkgs/desktops/gnome-3/extensions/arc-menu/fix_gmenu.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/extension.js
-+++ b/extension.js
-@@ -23,6 +23,8 @@
-
- const Me = imports.misc.extensionUtils.getCurrentExtension();
-
-+imports.gi.GIRepository.Repository.prepend_search_path('@gmenu_path@');
-+
- const {GLib, Gio, St} = imports.gi;
- const Constants = Me.imports.constants;
- const Controller = Me.imports.controller;
diff --git a/pkgs/desktops/gnome-3/extensions/arcmenu/default.nix b/pkgs/desktops/gnome-3/extensions/arcmenu/default.nix
new file mode 100644
index 000000000000..851a816c61c7
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/arcmenu/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchFromGitLab, glib, gettext, substituteAll, gnome-menus }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-arcmenu";
+  version = "5";
+
+  src = fetchFromGitLab {
+    owner = "arcmenu";
+    repo = "ArcMenu";
+    rev = "v${version}";
+    sha256 = "1w4avvnp08l7lkf76vc7wvfn1cd81l4r4dhz8qnai49rvrjgqcg3";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix_gmenu.patch;
+      gmenu_path = "${gnome-menus}/lib/girepository-1.0";
+    })
+  ];
+
+  buildInputs = [
+    glib gettext
+  ];
+
+  makeFlags = [ "INSTALLBASE=${placeholder "out"}/share/gnome-shell/extensions" ];
+
+  uuid = "arcmenu@arcmenu.com";
+
+  meta = with lib; {
+    description = "Application menu for GNOME Shell, designed to provide a more traditional user experience and workflow";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ dkabot ];
+    homepage = "https://gitlab.com/arcmenu/ArcMenu";
+  };
+}
diff --git a/pkgs/desktops/gnome-3/extensions/arcmenu/fix_gmenu.patch b/pkgs/desktops/gnome-3/extensions/arcmenu/fix_gmenu.patch
new file mode 100644
index 000000000000..5d8584f52a6a
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/arcmenu/fix_gmenu.patch
@@ -0,0 +1,11 @@
+--- a/extension.js
++++ b/extension.js
+@@ -23,6 +23,8 @@
+
+ const Me = imports.misc.extensionUtils.getCurrentExtension();
+
++imports.gi.GIRepository.Repository.prepend_search_path('@gmenu_path@');
++
+ const {GLib, Gio, St} = imports.gi;
+ const Constants = Me.imports.constants;
+ const Controller = Me.imports.controller;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bef22c21e98c..ab6e3410eb6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27393,7 +27393,7 @@ in
 
   gnomeExtensions = recurseIntoAttrs {
     appindicator = callPackage ../desktops/gnome-3/extensions/appindicator { };
-    arc-menu = callPackage ../desktops/gnome-3/extensions/arc-menu { };
+    arcmenu = callPackage ../desktops/gnome-3/extensions/arcmenu { };
     caffeine = callPackage ../desktops/gnome-3/extensions/caffeine { };
     clipboard-indicator = callPackage ../desktops/gnome-3/extensions/clipboard-indicator { };
     clock-override = callPackage ../desktops/gnome-3/extensions/clock-override { };
@@ -27431,6 +27431,7 @@ in
     mediaplayer = throw "gnomeExtensions.mediaplayer deprecated since 2019-09-23: retired upstream https://github.com/JasonLG1979/gnome-shell-extensions-mediaplayer/blob/master/README.md";
   } // lib.optionalAttrs (config.allowAliases or false) {
     unite-shell = gnomeExtensions.unite; # added 2021-01-19
+    arc-menu = gnomeExtensions.arcmenu; # added 2021-02-14
   };
 
   gnome-connections = callPackage ../desktops/gnome-3/apps/gnome-connections { };
