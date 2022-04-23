From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Falkon got included into KDE Gear - move from applications/networking/browsers to applications/kde
Date: Sat, 23 Apr 2022 18:14:18 +0000
Message-ID: <169990.patch.e67df3dbf783@nixpkgs.nixlore.dev>
In-Reply-To: <169990@nixpkgs.nixlore.dev>
References: <169990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169990/commits/e67df3dbf78350d597fb734d3ba69b3d428b5f32
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix             |  1 +
 pkgs/applications/kde/falkon.nix              | 36 ++++++++++++++
 .../networking/browsers/falkon/default.nix    | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 37 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/applications/kde/falkon.nix
 delete mode 100644 pkgs/applications/networking/browsers/falkon/default.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index d8838587d766..d5c8726e4552 100644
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
index 000000000000..1bad0e0c7422
--- /dev/null
+++ b/pkgs/applications/kde/falkon.nix
@@ -0,0 +1,36 @@
+{
+  mkDerivation, lib, stdenv,
+  extra-cmake-modules,
+
+  libpthreadstubs, libxcb, libXdmcp,
+  qtsvg, qttools, qtwebengine, qtx11extras,
+  qtwayland, kwallet
+}:
+
+mkDerivation {
+  pname = "falkon";
+  meta = with lib; {
+    description = "QtWebEngine based cross-platform web browser";
+    homepage    = "https://community.kde.org/Incubator/Projects/Falkon";
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms   = platforms.unix;
+  };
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
+    kwallet
+  ] ++ lib.optionals stdenv.isLinux [ qtwayland ];
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9fef9911001..207cc6571787 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29045,8 +29045,6 @@ with pkgs;
 
   quiterss = libsForQt514.callPackage ../applications/networking/newsreaders/quiterss {};
 
-  falkon = libsForQt5.callPackage ../applications/networking/browsers/falkon { };
-
   quodlibet = callPackage ../applications/audio/quodlibet {
     keybinder3 = null;
     libmodplug = null;
