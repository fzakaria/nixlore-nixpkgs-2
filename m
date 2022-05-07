From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lxde: refactor
Date: Sat, 07 May 2022 22:09:21 +0000
Message-ID: <172000.patch.c268cb0725f0@nixpkgs.nixlore.dev>
In-Reply-To: <172000@nixpkgs.nixlore.dev>
References: <172000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172000/commits/c268cb0725f0cef8539419bc20dc956fb9ce4a30
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more in line with the other desktops. Indeed it is strange to look at all
those lxde packages spread over all-packages.nix.
---
 pkgs/desktops/lxde/core/lxmenu-data.nix       | 20 -------------
 .../lxde/core/lxmenu-data/default.nix         | 20 +++++++++++++
 pkgs/desktops/lxde/default.nix                | 23 +++++++++++++++
 pkgs/top-level/all-packages.nix               | 29 +++++++------------
 4 files changed, 54 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/desktops/lxde/core/lxmenu-data.nix
 create mode 100644 pkgs/desktops/lxde/core/lxmenu-data/default.nix
 create mode 100644 pkgs/desktops/lxde/default.nix

diff --git a/pkgs/desktops/lxde/core/lxmenu-data.nix b/pkgs/desktops/lxde/core/lxmenu-data.nix
deleted file mode 100644
index e52445aa0b04..000000000000
--- a/pkgs/desktops/lxde/core/lxmenu-data.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, stdenv, fetchurl, intltool }:
-
-stdenv.mkDerivation rec {
-  pname = "lxmenu-data";
-  version = "0.1.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/lxde/${pname}-${version}.tar.xz";
-    sha256 = "9fe3218d2ef50b91190162f4f923d6524c364849f87bcda8b4ed8eb59b80bab8";
-  };
-
-  buildInputs = [ intltool ];
-
-  meta = {
-    homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2;
-    description = "Freedesktop.org desktop menus for LXDE";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/lxde/core/lxmenu-data/default.nix b/pkgs/desktops/lxde/core/lxmenu-data/default.nix
new file mode 100644
index 000000000000..e52445aa0b04
--- /dev/null
+++ b/pkgs/desktops/lxde/core/lxmenu-data/default.nix
@@ -0,0 +1,20 @@
+{ lib, stdenv, fetchurl, intltool }:
+
+stdenv.mkDerivation rec {
+  pname = "lxmenu-data";
+  version = "0.1.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/lxde/${pname}-${version}.tar.xz";
+    sha256 = "9fe3218d2ef50b91190162f4f923d6524c364849f87bcda8b4ed8eb59b80bab8";
+  };
+
+  buildInputs = [ intltool ];
+
+  meta = {
+    homepage = "https://lxde.org/";
+    license = lib.licenses.gpl2;
+    description = "Freedesktop.org desktop menus for LXDE";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
new file mode 100644
index 000000000000..702b4bbb67d5
--- /dev/null
+++ b/pkgs/desktops/lxde/default.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs }:
+
+lib.makeScope pkgs.newScope (self: with self; {
+
+  lxappearance = callPackage ./core/lxappearance { };
+
+  lxappearance-gtk2 = callPackage ./core/lxappearance {
+    gtk2 = gtk2-x11;
+    withGtk3 = false;
+  };
+
+  lxmenu-data = callPackage ./core/lxmenu-data { };
+
+  lxpanel = callPackage ./core/lxpanel {
+    gtk2 = gtk2-x11;
+  };
+
+  lxrandr = callPackage ./core/lxrandr { };
+
+  lxsession = callPackage ./core/lxsession { };
+
+  lxtask = callPackage ./core/lxtask { };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8a7e821ba92..96f3e4a07227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32493,24 +32493,17 @@ with pkgs;
 
   ### DESKTOPS/LXDE
 
-  lxappearance = callPackage ../desktops/lxde/core/lxappearance { };
-
-  lxappearance-gtk2 = callPackage ../desktops/lxde/core/lxappearance {
-    gtk2 = gtk2-x11;
-    withGtk3 = false;
-  };
-
-  lxmenu-data = callPackage ../desktops/lxde/core/lxmenu-data.nix { };
-
-  lxpanel = callPackage ../desktops/lxde/core/lxpanel {
-    gtk2 = gtk2-x11;
-  };
-
-  lxrandr = callPackage ../desktops/lxde/core/lxrandr { };
-
-  lxsession = callPackage ../desktops/lxde/core/lxsession { };
-
-  lxtask = callPackage ../desktops/lxde/core/lxtask { };
+  lxde = recurseIntoAttrs (callPackage ../desktops/lxde { });
+  # Backwards compatibility aliases
+  inherit (lxde)
+    lxappearance
+    lxappearance-gtk2
+    lxmenu-data
+    lxpanel
+    lxrandr
+    lxsession
+    lxtask
+  ;
 
   lxqt = recurseIntoAttrs (import ../desktops/lxqt {
     inherit pkgs;
