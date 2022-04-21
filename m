From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxpanel: switch to gtk3
Date: Thu, 21 Apr 2022 21:10:08 +0000
Message-ID: <169635.patch.48bec50545cb@nixpkgs.nixlore.dev>
In-Reply-To: <169635@nixpkgs.nixlore.dev>
References: <169635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169635/commits/48bec50545cb0364d5bf5c847a534c92a6f97318
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxpanel/default.nix | 71 +++++++++++----------
 pkgs/top-level/all-packages.nix             |  8 +--
 2 files changed, 42 insertions(+), 37 deletions(-)

diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
index 1208f9cd64cf..e0567751f6e3 100644
--- a/pkgs/desktops/lxde/core/lxpanel/default.nix
+++ b/pkgs/desktops/lxde/core/lxpanel/default.nix
@@ -1,25 +1,25 @@
 { lib
 , stdenv
-, fetchurl
-, pkg-config
+, autoreconfHook
+, fetchFromGitHub
+, cairo
+, curl
+, gdk-pixbuf
+, gdk-pixbuf-xlib
 , gettext
-, m4
+, gtk3
 , intltool
-, libxmlxx
-, keybinder
-, gtk2
+, keybinder3
 , libX11
-, libfm
-, libwnck2
 , libXmu
 , libXpm
-, cairo
-, gdk-pixbuf
-, gdk-pixbuf-xlib
-, menu-cache
+, libfm
+, libwnck
+, libxmlxx
 , lxmenu-data
+, menu-cache
+, pkg-config
 , wirelesstools
-, curl
 , supportAlsa ? false, alsa-lib
 }:
 
@@ -27,36 +27,41 @@ stdenv.mkDerivation rec {
   pname = "lxpanel";
   version = "0.10.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/lxde/${pname}-${version}.tar.xz";
-    sha256 = "sha256-HjGPV9fja2HCOlBNA9JDDHja0ULBgERRBh8bPqVEHug=";
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxpanel";
+    rev = version;
+    hash = "sha256-YUoDFO+Ip6uWjXMP+PTJqcfiGPAE4EfjQz8F4M0FxZM=";
   };
 
-  nativeBuildInputs = [ pkg-config gettext m4 intltool libxmlxx ];
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    intltool
+    libxmlxx
+    pkg-config
+  ];
+
   buildInputs = [
-    keybinder
-    gtk2
-    libX11
-    libfm
-    libwnck2
-    libXmu
-    libXpm
     cairo
+    curl
     gdk-pixbuf
     gdk-pixbuf-xlib.dev
-    menu-cache
+    gtk3
+    keybinder3
+    libX11
+    libXmu
+    libXpm
+    libfm
+    libwnck
     lxmenu-data
-    m4
+    menu-cache
     wirelesstools
-    curl
   ] ++ lib.optional supportAlsa alsa-lib;
 
-  postPatch = ''
-    substituteInPlace src/Makefile.in \
-      --replace "@PACKAGE_CFLAGS@" "@PACKAGE_CFLAGS@ -I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
-    substituteInPlace plugins/Makefile.in \
-      --replace "@PACKAGE_CFLAGS@" "@PACKAGE_CFLAGS@ -I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
-  '';
+  configureFlags = [
+    "--enable-gtk3"
+  ];
 
   meta = with lib; {
     description = "Lightweight X11 desktop panel for LXDE";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 434d94509ab4..ec1d4c378ab1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14116,9 +14116,7 @@ with pkgs;
 
   lxmenu-data = callPackage ../desktops/lxde/core/lxmenu-data.nix { };
 
-  lxpanel = callPackage ../desktops/lxde/core/lxpanel {
-    gtk2 = gtk2-x11;
-  };
+  lxpanel = callPackage ../desktops/lxde/core/lxpanel { };
 
   lxtask = callPackage ../desktops/lxde/core/lxtask { };
 
@@ -18344,7 +18342,9 @@ with pkgs;
 
   libfishsound = callPackage ../development/libraries/libfishsound { };
 
-  libfm = callPackage ../development/libraries/libfm { };
+  libfm = callPackage ../development/libraries/libfm {
+    withGtk3 = true;
+  };
   libfm-extra = libfm.override {
     extraOnly = true;
   };
