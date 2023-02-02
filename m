From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsForQt5.qtsystems: Move to pkgs/development/libraries/qt-5
Date: Thu, 02 Feb 2023 13:04:50 +0000
Message-ID: <214179.patch.a7d5904ab99a@nixpkgs.nixlore.dev>
In-Reply-To: <214179@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179/commits/a7d5904ab99af366fdbbdc5ac745c0fbb03abaa9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examples & tests dropped because they're harder to get working there, and most other modules don't bother with either.
---
 .../libraries/qt-5/5.15/default.nix           |   8 ++
 pkgs/development/libraries/qt-5/5.15/srcs.nix |  11 ++
 .../libraries/qt-5/modules/qtsystems.nix      |  47 +++++++
 .../libraries/qtsystems/default.nix           | 116 ------------------
 pkgs/top-level/qt5-packages.nix               |   2 -
 5 files changed, 66 insertions(+), 118 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtsystems.nix
 delete mode 100644 pkgs/development/libraries/qtsystems/default.nix

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 2829bb0be027..c8aaf6d0bd5b 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -53,6 +53,13 @@ let
     ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
+    qtsystems = [
+      # Enable building with udisks support
+      (fetchpatch {
+        url = "https://salsa.debian.org/qt-kde-team/qt/qtsystems/-/raw/a23fd92222c33479d7f3b59e48116def6b46894c/debian/patches/2001_build_with_udisk.patch";
+        hash = "sha256-B/z/+tai01RU/bAJSCp5a0/dGI8g36nwso8MiJv27YM=";
+      })
+    ];
     qtwebengine = [
       (fetchpatch {
         url = "https://raw.githubusercontent.com/Homebrew/formula-patches/a6f16c6daea3b5a1f7bc9f175d1645922c131563/qt5/qt5-webengine-python3.patch";
@@ -159,6 +166,7 @@ let
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
+      qtsystems = callPackage ../modules/qtsystems.nix {};
       qtscxml = callPackage ../modules/qtscxml.nix {};
       qttools = callPackage ../modules/qttools.nix {};
       qttranslations = callPackage ../modules/qttranslations.nix {};
diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index 19f36c337e5c..3cf0694d82bb 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -34,6 +34,17 @@ lib.mapAttrs mk (lib.importJSON ./srcs-generated.json)
     version = "5.212.0-alpha4";
   };
 
+  # qtsystems has no official releases
+  qtsystems = {
+    version = "unstable-2019-01-03";
+    src = fetchFromGitHub {
+      owner = "qt";
+      repo = "qtsystems";
+      rev = "e3332ee38d27a134cef6621fdaf36687af1b6f4a";
+      hash = "sha256-P8MJgWiDDBCYo+icbNva0LODy0W+bmQTS87ggacuMP0=";
+    };
+  };
+
   catapult = fetchgit {
     url = "https://chromium.googlesource.com/catapult";
     rev = "5eedfe23148a234211ba477f76fc2ea2e8529189";
diff --git a/pkgs/development/libraries/qt-5/modules/qtsystems.nix b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
new file mode 100644
index 000000000000..31ffeda98cb1
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
@@ -0,0 +1,47 @@
+{ qtModule
+, stdenv
+, lib
+, bluez
+, libevdev
+, libX11
+, pkg-config
+, qtbase
+, udev
+}:
+
+qtModule {
+  pname = "qtsystems";
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
+  qtInputs = [
+    qtbase
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    bluez
+    libevdev
+    libX11
+    udev
+  ];
+
+  qmakeFlags = [
+    "CONFIG+=git_build"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "CONFIG+=ofono"
+    "CONFIG+=udisks"
+    "CONFIG+=upower"
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+}
diff --git a/pkgs/development/libraries/qtsystems/default.nix b/pkgs/development/libraries/qtsystems/default.nix
deleted file mode 100644
index da3e441102f7..000000000000
--- a/pkgs/development/libraries/qtsystems/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ mkDerivation
-, stdenv
-, lib
-, fetchFromGitHub
-, fetchpatch
-, bluez
-, dbus
-, libevdev
-, libX11
-, perl
-, pkg-config
-, qmake
-, qtbase
-, qtdeclarative
-, udev
-# No examples available on Darwin
-, withExamples ? (!stdenv.hostPlatform.isDarwin)
-}:
-
-mkDerivation rec {
-  pname = "qtsystems";
-  version = "unstable-2019-01-03";
-
-  src = fetchFromGitHub {
-    owner = "qt";
-    repo = "qtsystems";
-    rev = "e3332ee38d27a134cef6621fdaf36687af1b6f4a";
-    hash = "sha256-P8MJgWiDDBCYo+icbNva0LODy0W+bmQTS87ggacuMP0=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patches = [
-    # Enable building with udisks support
-    (fetchpatch {
-      url = "https://salsa.debian.org/qt-kde-team/qt/qtsystems/-/raw/a23fd92222c33479d7f3b59e48116def6b46894c/debian/patches/2001_build_with_udisk.patch";
-      hash = "sha256-B/z/+tai01RU/bAJSCp5a0/dGI8g36nwso8MiJv27YM=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace src/tools/{servicefw,sfwlisten}/*.pro \
-      --replace '$$[QT_INSTALL_BINS]' "$dev/bin/"
-    substituteInPlace $(find examples -name '*.pro') \
-      --replace '$$[QT_INSTALL_EXAMPLES]' "$dev/share/examples"
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    perl
-    pkg-config
-    qmake
-  ];
-
-  buildInputs = [
-    qtbase
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    bluez
-    libevdev
-    libX11
-    udev
-  ] ++ lib.optionals withExamples [
-    qtdeclarative
-  ];
-
-  nativeCheckInputs = [
-    dbus
-  ];
-
-  qmakeFlags = [
-    "CONFIG+=git_build"
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "CONFIG+=ofono"
-    "CONFIG+=udisks"
-    "CONFIG+=upower"
-  ] ++ lib.optionals withExamples [
-    "QT_BUILD_PARTS+=examples"
-  ] ++ lib.optionals doCheck [
-    "CONFIG+=tests"
-    "QT_BUILD_PARTS+=tests"
-  ];
-
-  dontWrapQtApps = true;
-
-  # No test cases available on Darwin
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
-
-  checkPhase = ''
-    runHook preCheck
-
-    export HOME=$PWD
-    export XDG_DATA_HOME=$PWD/.local/share
-    export LD_LIBRARY_PATH=$PWD/lib
-    dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- make check -C tests
-
-    runHook postCheck
-  '';
-
-  postFixup = lib.optionalString withExamples ''
-    for example in $(find $dev/share/examples -type f -executable); do
-      wrapQtApp $example
-    done
-  '';
-
-  meta = with lib; {
-    description = "Qt Systems";
-    homepage = "https://github.com/qt/qtsystems";
-    license = with licenses; [ lgpl3Only /* or */ gpl2Plus ];
-    platforms = platforms.all;
-    maintainers = with maintainers; [ OPNA2608 ];
-  };
-}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 2ae0fd5ea7c3..f8139b7dab52 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -216,8 +216,6 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qtstyleplugin-kvantum = callPackage ../development/libraries/qtstyleplugin-kvantum { };
 
-  qtsystems = callPackage ../development/libraries/qtsystems { };
-
   quazip = callPackage ../development/libraries/quazip { };
 
   qwt = callPackage ../development/libraries/qwt/default.nix { };
