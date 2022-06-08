From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] polychromatic: bump to 0.7.2; fix build
Date: Wed, 08 Jun 2022 17:52:05 +0000
Message-ID: <176932.patch.4031163754bb@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/4031163754bbd0a8e7e8f0758496850f765f669a
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 0.7.0 -> 0.7.2
* add `qtWrapperArgs` to `makeWrapperArgs`
* format with `nixpkgs-fmt`
* call `scripts/build-styles.sh` during `postPatch`
   * patch `sassc` and `sass` references to point directly to binary from
   `sassc` input
---
 .../misc/polychromatic/default.nix            | 116 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   2 -
 2 files changed, 63 insertions(+), 55 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index b726174aad63..842f49e89771 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -5,83 +5,93 @@
 , glib
 , pkgconfig
 , qt5
-, buildPythonApplication
 , hicolor-icon-theme
 , gdk-pixbuf
 , imagemagick
 , desktop-file-utils
 , ninja
 , meson
-, sass
 , sassc
 , ibus
 , usbutils
 , xorg
-, pythonPackages
+, python3Packages
 , gobject-introspection
 , gtk3
 , wrapGAppsHook
+, libappindicator-gtk3
 }:
 
-  buildPythonApplication rec {
-    name = "polychromatic-${version}";
-    version = "0.7.0";
+python3Packages.buildPythonApplication rec {
+  name = "polychromatic";
+  version = "0.7.2";
 
-    format = "other";
+  format = "other";
 
-    src = fetchFromGitHub {
-      owner = "polychromatic";
-      repo = "polychromatic";
-      rev = "v${version}";
-      sha256 = "0sb0h90v9k0z5321zprdxqh5mmvx39avapj7m09xxlq3qacc17qh";
-    };
+  src = fetchFromGitHub {
+    owner = "polychromatic";
+    repo = "polychromatic";
+    rev = "v${version}";
+    sha256 = "109p89d56qp0pybhrwx9n7xzj5jg74pihh4ic5c6nzjbyjkc9xjn";
+  };
 
-    postPatch = ''
-      patchShebangs scripts
-    '';
+  postPatch = ''
+    patchShebangs scripts
+    
+    substituteInPlace scripts/build-styles.sh \
+      --replace '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
+      --replace '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
+
+    substituteInPlace pylib/common.py --replace "/usr/share/polychromatic" "$out/share/polychromatic"
+
+    scripts/build-styles.sh
+  '';
 
+  buildInputs = [
+    cairo
+    hicolor-icon-theme
+  ];
 
-    buildInputs = [
-      cairo
-      hicolor-icon-theme
-    ];
+  pythonPath = with python3Packages; [
+    openrazer
+    pyqt5
+    pyqtwebengine
+  ];
 
-    pythonPath = with pythonPackages; [
-      openrazer
-      pyqt5
-      pyqtwebengine
-    ];
+  propagatedBuildInputs = with python3Packages; [
+    xorg.libxcb
+    colour
+    colorama
+    setproctitle
+    openrazer
+    openrazer-daemon
+    requests
+    ibus
+    usbutils
+    pyqt5
+    libappindicator-gtk3
+  ];
 
-    propagatedBuildInputs = with pythonPackages; [
-      xorg.libxcb
-      colour
-      colorama
-      setproctitle
-      openrazer
-      openrazer-daemon
-      requests
-      ibus
-      usbutils
-      pyqt5
-    ];
+  nativePropagatedBuildInputs = [
+    gobject-introspection
+    gtk3
+    gdk-pixbuf
+    imagemagick
+  ];
 
-    nativePropagatedBuildInputs = [
-      gobject-introspection
-      gtk3
-      gdk-pixbuf
-      imagemagick
-    ];
+  nativeBuildInputs = with python3Packages; [
+    pyqt5
+    desktop-file-utils
+    qt5.wrapQtAppsHook
+    wrapGAppsHook
+    ninja
+    meson
+    sassc
+  ];
 
-    nativeBuildInputs = with pythonPackages; [
-      pyqt5
-      desktop-file-utils
-      qt5.wrapQtAppsHook
-      wrapGAppsHook
-      sass
-      sassc
-      ninja
-      meson
-    ];
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
 
   meta = with lib; {
     homepage = "https://polychromatic.app/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92a3bee54031..ed514c13bf5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24731,8 +24731,6 @@ with pkgs;
 
   polychromatic = libsForQt5.callPackage ../applications/misc/polychromatic {
     inherit (pkgs) meson wrapGAppsHook;
-    pythonPackages = python3Packages;
-    inherit (python3Packages) buildPythonApplication;
   };
 
   polytopes_db = callPackage ../data/misc/polytopes_db { };
