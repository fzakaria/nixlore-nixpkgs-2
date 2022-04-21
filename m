From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] falkon: 3.2.0 -> 22.04.0, kde gear
Date: Thu, 21 Apr 2022 15:50:21 +0000
Message-ID: <169600.patch.69b03815604f@nixpkgs.nixlore.dev>
In-Reply-To: <169600@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600/commits/69b03815604f684b45372797d14d08a35bb7a1a9
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix             |  1 +
 pkgs/applications/kde/falkon.nix              | 40 +++++++++++++++
 .../networking/browsers/falkon/default.nix    | 49 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 42 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/applications/kde/falkon.nix
 delete mode 100644 pkgs/applications/networking/browsers/falkon/default.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 933f8e46fe22..8bd3dcb87040 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -86,6 +86,7 @@ let
       dragon = callPackage ./dragon.nix {};
       elisa = callPackage ./elisa.nix {};
       eventviews = callPackage ./eventviews.nix {};
+      falkon = callPackage ./falkon.nix {};
       ffmpegthumbs = callPackage ./ffmpegthumbs.nix { };
       filelight = callPackage ./filelight.nix {};
       granatier = callPackage ./granatier.nix {};
diff --git a/pkgs/applications/kde/falkon.nix b/pkgs/applications/kde/falkon.nix
new file mode 100644
index 000000000000..94cf6f5cfd25
--- /dev/null
+++ b/pkgs/applications/kde/falkon.nix
@@ -0,0 +1,40 @@
+{ stdenv, mkDerivation, lib, fetchFromGitHub, fetchpatch
+, cmake, extra-cmake-modules, pkg-config
+, libpthreadstubs, libxcb, libXdmcp
+, qtsvg, qttools, qtwebengine, qtx11extras
+, qtwayland, wrapQtAppsHook
+, kwallet, kpurpose, karchive, kio
+}:
+
+mkDerivation rec {
+  pname = "falkon";
+
+  preConfigure = ''
+    export NONBLOCK_JS_DIALOGS=true
+    export KDE_INTEGRATION=true
+    export GNOME_INTEGRATION=false
+    export FALKON_PREFIX=$out
+  '';
+
+  buildInputs = [
+    libpthreadstubs libxcb libXdmcp
+    qtsvg qttools qtwebengine qtx11extras
+    kwallet kpurpose karchive kio
+  ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    qttools
+    wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    description = "QtWebEngine based cross-platform web browser";
+    homepage    = "https://www.falkon.org";
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
deleted file mode 100644
index 6b525fbca9f7..000000000000
--- a/pkgs/applications/networking/browsers/falkon/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ stdenv, mkDerivation, lib, fetchFromGitHub, fetchpatch
-, cmake, extra-cmake-modules, pkg-config, qmake
-, libpthreadstubs, libxcb, libXdmcp
-, qtsvg, qttools, qtwebengine, qtx11extras
-, qtwayland, wrapQtAppsHook
-, kwallet
-}:
-
-mkDerivation rec {
-  pname = "falkon";
-  version = "3.2.0";
-
-  src = fetchFromGitHub {
-    owner  = "KDE";
-    repo   = "falkon";
-    rev    = "v${version}";
-    sha256 = "sha256-esi9YWd1PtQpDBhI1NtWEjZIoMoNUpAF+kQad67mLzE=";
-  };
-
-  preConfigure = ''
-    export NONBLOCK_JS_DIALOGS=true
-    export KDE_INTEGRATION=true
-    export GNOME_INTEGRATION=false
-    export FALKON_PREFIX=$out
-  '';
-
-  buildInputs = [
-    libpthreadstubs libxcb libXdmcp
-    qtsvg qttools qtwebengine qtx11extras
-    kwallet
-  ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    description = "QtWebEngine based cross-platform web browser";
-    homepage    = "https://community.kde.org/Incubator/Projects/Falkon";
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6f8e864fb1f8..6276b00de2d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1497,7 +1497,7 @@ mapAliases ({
 
   inherit (plasma5Packages)
     akonadi akregator ark bluedevil bomber bovo breeze-grub breeze-gtk
-    breeze-icons breeze-plymouth breeze-qt5 discover dolphin dragon elisa
+    breeze-icons breeze-plymouth breeze-qt5 discover dolphin dragon elisa falkon
     ffmpegthumbs filelight granatier gwenview k3b kactivitymanagerd kaddressbook
     kalendar kalzium kapman kapptemplate kate katomic kblackbox kblocks kbounce
     kcachegrind kcalc kcharselect kcolorchooser kde-cli-tools kde-gtk-config
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9406627cfad4..27c92c51ca97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29051,8 +29051,6 @@ with pkgs;
 
   quiterss = libsForQt514.callPackage ../applications/networking/newsreaders/quiterss {};
 
-  falkon = libsForQt5.callPackage ../applications/networking/browsers/falkon { };
-
   quodlibet = callPackage ../applications/audio/quodlibet {
     keybinder3 = null;
     libmodplug = null;
