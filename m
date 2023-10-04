From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icewm: migrate to by-name
Date: Wed, 04 Oct 2023 12:51:43 +0000
Message-ID: <258992.patch.00d4f171b914@nixpkgs.nixlore.dev>
In-Reply-To: <258992@nixpkgs.nixlore.dev>
References: <258992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258992/commits/00d4f171b914c2582cde524abbdf9784feec50dd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/icewm/default.nix         | 125 ------------------
 pkgs/by-name/ic/icewm/package.nix             | 125 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 125 insertions(+), 127 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/icewm/default.nix
 create mode 100644 pkgs/by-name/ic/icewm/package.nix

diff --git a/pkgs/applications/window-managers/icewm/default.nix b/pkgs/applications/window-managers/icewm/default.nix
deleted file mode 100644
index 4bf4d2293c42..000000000000
--- a/pkgs/applications/window-managers/icewm/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, expat
-, flac
-, fontconfig
-, freetype
-, fribidi
-, gdk-pixbuf
-, gdk-pixbuf-xlib
-, gettext
-, giflib
-, glib
-, imlib2
-, libICE
-, libSM
-, libX11
-, libXcomposite
-, libXdamage
-, libXdmcp
-, libXext
-, libXfixes
-, libXft
-, libXinerama
-, libXpm
-, libXrandr
-, libjpeg
-, libogg
-, libpng
-, libpthreadstubs
-, libsndfile
-, libtiff
-, libxcb
-, mkfontdir
-, pcre2
-, perl
-, pkg-config
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "icewm";
-  version = "3.4.2";
-
-  src = fetchFromGitHub {
-    owner = "ice-wm";
-    repo = "icewm";
-    rev = finalAttrs.version;
-    hash = "sha256-s1gupU5AOQOMqz8YRMIBc2Oe7DMnlGgXitcq7CFWwSE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    expat
-    flac
-    fontconfig
-    freetype
-    fribidi
-    gdk-pixbuf
-    gdk-pixbuf-xlib
-    gettext
-    giflib
-    glib
-    imlib2
-    libICE
-    libSM
-    libX11
-    libXcomposite
-    libXdamage
-    libXdmcp
-    libXext
-    libXfixes
-    libXft
-    libXinerama
-    libXpm
-    libXrandr
-    libjpeg
-    libogg
-    libpng
-    libpthreadstubs
-    libsndfile
-    libtiff
-    libxcb
-    mkfontdir
-    pcre2
-  ];
-
-  cmakeFlags = [
-    "-DPREFIX=$out"
-    "-DCFGDIR=/etc/icewm"
-  ];
-
-  # install legacy themes
-  postInstall = ''
-    cp -r ../lib/themes/{gtk2,Natural,nice,nice2,warp3,warp4,yellowmotif} \
-      $out/share/icewm/themes/
-  '';
-
-  meta = with lib; {
-    homepage = "https://ice-wm.org/";
-    description = "A simple, lightweight X window manager";
-    longDescription = ''
-      IceWM is a window manager for the X Window System. The goal of IceWM is
-      speed, simplicity, and not getting in the user’s way. It comes with a
-      taskbar with pager, global and per-window keybindings and a dynamic menu
-      system. Application windows can be managed by keyboard and mouse. Windows
-      can be iconified to the taskbar, to the tray, to the desktop or be made
-      hidden. They are controllable by a quick switch window (Alt+Tab) and in a
-      window list. A handful of configurable focus models are menu-selectable.
-      Setups with multiple monitors are supported by RandR and Xinerama. IceWM
-      is very configurable, themeable and well documented. It includes an
-      optional external background wallpaper manager with transparency support,
-      a simple session manager and a system tray.
-    '';
-    license = licenses.lgpl2Only;
-    maintainers = [ maintainers.AndersonTorres ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
new file mode 100644
index 000000000000..4bf4d2293c42
--- /dev/null
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -0,0 +1,125 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, expat
+, flac
+, fontconfig
+, freetype
+, fribidi
+, gdk-pixbuf
+, gdk-pixbuf-xlib
+, gettext
+, giflib
+, glib
+, imlib2
+, libICE
+, libSM
+, libX11
+, libXcomposite
+, libXdamage
+, libXdmcp
+, libXext
+, libXfixes
+, libXft
+, libXinerama
+, libXpm
+, libXrandr
+, libjpeg
+, libogg
+, libpng
+, libpthreadstubs
+, libsndfile
+, libtiff
+, libxcb
+, mkfontdir
+, pcre2
+, perl
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "icewm";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "ice-wm";
+    repo = "icewm";
+    rev = finalAttrs.version;
+    hash = "sha256-s1gupU5AOQOMqz8YRMIBc2Oe7DMnlGgXitcq7CFWwSE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    expat
+    flac
+    fontconfig
+    freetype
+    fribidi
+    gdk-pixbuf
+    gdk-pixbuf-xlib
+    gettext
+    giflib
+    glib
+    imlib2
+    libICE
+    libSM
+    libX11
+    libXcomposite
+    libXdamage
+    libXdmcp
+    libXext
+    libXfixes
+    libXft
+    libXinerama
+    libXpm
+    libXrandr
+    libjpeg
+    libogg
+    libpng
+    libpthreadstubs
+    libsndfile
+    libtiff
+    libxcb
+    mkfontdir
+    pcre2
+  ];
+
+  cmakeFlags = [
+    "-DPREFIX=$out"
+    "-DCFGDIR=/etc/icewm"
+  ];
+
+  # install legacy themes
+  postInstall = ''
+    cp -r ../lib/themes/{gtk2,Natural,nice,nice2,warp3,warp4,yellowmotif} \
+      $out/share/icewm/themes/
+  '';
+
+  meta = with lib; {
+    homepage = "https://ice-wm.org/";
+    description = "A simple, lightweight X window manager";
+    longDescription = ''
+      IceWM is a window manager for the X Window System. The goal of IceWM is
+      speed, simplicity, and not getting in the user’s way. It comes with a
+      taskbar with pager, global and per-window keybindings and a dynamic menu
+      system. Application windows can be managed by keyboard and mouse. Windows
+      can be iconified to the taskbar, to the tray, to the desktop or be made
+      hidden. They are controllable by a quick switch window (Alt+Tab) and in a
+      window list. A handful of configurable focus models are menu-selectable.
+      Setups with multiple monitors are supported by RandR and Xinerama. IceWM
+      is very configurable, themeable and well documented. It includes an
+      optional external background wallpaper manager with transparency support,
+      a simple session manager and a system tray.
+    '';
+    license = licenses.lgpl2Only;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2465258dea29..abba8225497f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32932,8 +32932,6 @@ with pkgs;
 
   ical2orgpy = callPackage ../tools/misc/ical2orgpy { };
 
-  icewm = callPackage ../applications/window-managers/icewm { };
-
   icon-library = callPackage ../applications/graphics/icon-library { };
 
   id3v2 = callPackage ../applications/audio/id3v2 { };
