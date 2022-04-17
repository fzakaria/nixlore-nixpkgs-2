From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] another try
Date: Sun, 17 Apr 2022 14:22:39 +0000
Message-ID: <169055.patch.4490ceb67337@nixpkgs.nixlore.dev>
In-Reply-To: <169055@nixpkgs.nixlore.dev>
References: <169055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169055/commits/4490ceb67337194504ab41f8c4b45434a2839ed7
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/maui/default.nix                | 54 ++++++++++++++++
 pkgs/desktops/maui/maui-shell.nix             | 63 +++++--------------
 .../development/libraries/mauikit/default.nix |  5 +-
 pkgs/top-level/all-packages.nix               |  8 +++
 4 files changed, 79 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/desktops/maui/default.nix

diff --git a/pkgs/desktops/maui/default.nix b/pkgs/desktops/maui/default.nix
new file mode 100644
index 000000000000..7033dde8ebb3
--- /dev/null
+++ b/pkgs/desktops/maui/default.nix
@@ -0,0 +1,54 @@
+{ pkgs, mkDerivation, qtbase, fetchFromGitHub, qtquickcontrols2, cmake, 
+  extra-cmake-modules, kwindowsystem, kconfig, knotifications, ki18n, kio,
+  krunner, kactivities, kwayland, prison, kpackage, knotifyconfig, kidletime,
+  kpeople, kdesu, kactivities-stats,
+  ktexteditor, kinit, kunitconversion,
+  kitemmodels, phonon, polkit-qt, kauth,
+  polkit-kde-agent, polkit, mauikit, mauikit-filebrowsing,
+  bluedevil, plasma-pa, plasma-nm, kdelibs4support, bluez-qt }:
+
+mkDerivation rec {
+  pname = "maui-shell";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    repo = "maui-shell";
+    owner = "Nitrux";
+
+    #url = "https://github.com/Nitrux/maui-shell.git";
+    rev = "master";
+    sha256 = "sha256-h/7oQVFSnJbFEGEsOc5DxR2xJEIZ2FYWYb9sMV/DHS0="; 
+    #rev = "60472aff5cd9c309286c162ee1c468c5a6bba57d";
+    #ref = "refs/tags/v${version}";
+    #rev = "61ae7f296097700359efc96ad91b7d984434c543";
+  };
+ 
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ extra-cmake-modules kwindowsystem 
+      kconfig knotifications ki18n kio 
+      krunner kactivities qtbase qtquickcontrols2 
+      kwayland prison kpackage knotifyconfig kidletime 
+      kpeople kdesu kactivities-stats
+      ktexteditor kinit kunitconversion
+      kitemmodels phonon polkit-qt kauth
+      polkit-kde-agent polkit mauikit mauikit-filebrowsing
+      plasma-nm bluedevil kdelibs4support plasma-pa bluez-qt
+  ];
+  
+  #postInstall = ''
+  #  addToSearchPath QML2_IMPORT_PATH "${qt5.full}/lib/qt5/qml"
+  #  wrapProgram $out/bin/cask \
+  #    --prefix QML_IMPORT_PATH : "$QML_IMPORT_PATH" \
+  #    --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH"
+  #'';
+
+  preFixup = ''
+    gapsWrapperArgs+=(
+      --set QT_QPA_PLATFORM "xcb"
+    )
+  '';
+
+  enableParallelBuilding = true;
+}
+
diff --git a/pkgs/desktops/maui/maui-shell.nix b/pkgs/desktops/maui/maui-shell.nix
index db1a88426fbe..062693e8ab64 100644
--- a/pkgs/desktops/maui/maui-shell.nix
+++ b/pkgs/desktops/maui/maui-shell.nix
@@ -1,54 +1,20 @@
-let
-  nixpkgs = import <nixpkgs> {};
+nixpkgs = import <nixpkgs> {};
 
-  inherit (nixpkgs) libsForQt5 pkgs stdenv lib polkit;
-/*
-  mauikit = stdenv.mkDerivation rec {
-    pname = "mauikit";
-    version = "2.1.1";
+inherit (nixpkgs) libsForQt5 pkgs stdenv lib polkit;
 
-    src = builtins.fetchGit {
-      url = "https://invent.kde.org/maui/mauikit.git";
-      ref = "refs/tags/v${version}";
-      rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
-    };
+mkDerivation rec {
+  pname = "maui-shell";
+  version = "0.5.0";
 
-    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
-
-    enableParallelBuilding = true;
+  src = builtins.fetchGit {
+    url = "https://github.com/Nitrux/maui-shell.git";
+    ref = "refs/tags/v${version}";
+    rev = "61ae7f296097700359efc96ad91b7d984434c543";
   };
 
-  mauikit-filebrowsing = stdenv.mkDerivation rec {
-    pname = "mauikit-filebrowsing";
-    version = "2.1.1";
-
-    src = builtins.fetchGit {
-      url = "https://invent.kde.org/maui/mauikit-filebrowsing.git";
-      ref = "refs/tags/v${version}";
-      rev = "aca5421777b2c49e221ceddc8afc6e8e52a40318";
-    };
-
-    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
+  nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
 
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit ];
-
-    enableParallelBuilding = true;
-  };
-*/
-  maui-shell = mkDerivation rec {
-    pname = "maui-shell";
-    version = "0.5.0";
-
-    src = builtins.fetchGit {
-      url = "https://github.com/Nitrux/maui-shell.git";
-      ref = "refs/tags/v${version}";
-      rev = "61ae7f296097700359efc96ad91b7d984434c543";
-    };
-
-    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
-
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full 
+  buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full 
       libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio 
       libsForQt5.krunner libsForQt5.kactivities 
       libsForQt5.kwayland libsForQt5.prison libsForQt5.kpackage libsForQt5.knotifyconfig libsForQt5.kidletime 
@@ -56,9 +22,8 @@ let
       libsForQt5.ktexteditor libsForQt5.kinit libsForQt5.kunitconversion
       libsForQt5.kitemmodels libsForQt5.phonon libsForQt5.polkit-qt libsForQt5.kauth
       libsForQt5.polkit-kde-agent polkit libsForQt5.mauikit libsForQt5.mauikit-filebrowsing
-    ];
+  ];
 
-    enableParallelBuilding = true;
-  };
+  enableParallelBuilding = true;
+};
 
-in maui-shell
diff --git a/pkgs/development/libraries/mauikit/default.nix b/pkgs/development/libraries/mauikit/default.nix
index 22e3748fe48b..905a8ef7ecf3 100644
--- a/pkgs/development/libraries/mauikit/default.nix
+++ b/pkgs/development/libraries/mauikit/default.nix
@@ -20,8 +20,9 @@ mkDerivation rec {
     domain = "invent.kde.org";
     owner = "maui";
     repo = "mauikit";
-    rev = "v${version}";
-    hash = "sha256-INvh+J484xkAsNGtYdf8NGGpFGp2AG7s9UYESoem3QY=";
+    rev = "master"; 
+    #rev = "v${version}";
+    sha256 = "sha256-uatsvO/YiYCa5IqYR5sufwgiKi/PaKN66fVB0Ao49uA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cb33763c823..088c8a43593b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32065,6 +32065,14 @@ with pkgs;
     inherit qt5 libsForQt5;
   });
 
+  maui-shell = libsForQt5.callPackage ../desktops/maui { };
+
+#  maui-shell = recurseIntoAttrs (import ../desktops/maui {
+ #   inherit pkgs;
+    #inherit (lib) makeScope;
+    #inherit qt5 libsForQt5;
+ # });
+
   mate = recurseIntoAttrs (callPackage ../desktops/mate { });
 
   pantheon = recurseIntoAttrs (callPackage ../desktops/pantheon { });
