From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx{,2}: drop
Date: Fri, 17 Feb 2023 05:42:39 +0000
Message-ID: <216748.patch.1301a1a997d7@nixpkgs.nixlore.dev>
In-Reply-To: <216748@nixpkgs.nixlore.dev>
References: <216748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216748/commits/1301a1a997d75872d6c631a21c74df66cb4fed5d
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has officially abandoned the project as of 2021 [0], there's been
no release since 2016, it uses the EoL Qt 4, and alternatives like
KeePassXC exist.

Also move KeePassXC to its own directory -- it doesn't make sense to
have it in KeePassX's folder anymore.

[0]: https://www.keepassx.org/index.html%3Fp=636.html
---
 .../manual/release-notes/rl-2305.section.md   |   2 +
 pkgs/applications/misc/keepassx/2.0.nix       |  22 ---
 pkgs/applications/misc/keepassx/community.nix | 135 ------------------
 pkgs/applications/misc/keepassx/darwin.patch  |  37 -----
 pkgs/applications/misc/keepassx/default.nix   |  25 ----
 pkgs/applications/misc/keepassx/random.patch  |  13 --
 pkgs/applications/misc/keepassxc/darwin.patch |  37 +++++
 pkgs/applications/misc/keepassxc/default.nix  | 135 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 +-
 10 files changed, 177 insertions(+), 235 deletions(-)
 delete mode 100644 pkgs/applications/misc/keepassx/2.0.nix
 delete mode 100644 pkgs/applications/misc/keepassx/community.nix
 delete mode 100644 pkgs/applications/misc/keepassx/darwin.patch
 delete mode 100644 pkgs/applications/misc/keepassx/default.nix
 delete mode 100644 pkgs/applications/misc/keepassx/random.patch
 create mode 100644 pkgs/applications/misc/keepassxc/darwin.patch
 create mode 100644 pkgs/applications/misc/keepassxc/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index bd709d4b1659..d50438ddb611 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -78,6 +78,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `git-bug` has been updated to at least version 0.8.0, which includes backwards incompatible changes. The `git-bug-migration` package can be used to upgrade existing repositories.
 
+- `keepassx` and `keepassx2` have been removed, due to upstream [stopping development](https://www.keepassx.org/index.html%3Fp=636.html). Consider [KeePassXC](https://keepassxc.org) as a maintained alternative.
+
 - The `services.kubo.settings` option is now no longer stateful. If you changed any of the options in `services.kubo.settings` in the past and then removed them from your NixOS configuration again, those changes are still in your Kubo configuration file but will now be reset to the default. If you're unsure, you may want to make a backup of your configuration file (probably /var/lib/ipfs/config) and compare after the update.
 
 - The EC2 image module no longer fetches instance metadata in stage-1. This results in a significantly smaller initramfs, since network drivers no longer need to be included, and faster boots, since metadata fetching can happen in parallel with startup of other services.
diff --git a/pkgs/applications/misc/keepassx/2.0.nix b/pkgs/applications/misc/keepassx/2.0.nix
deleted file mode 100644
index 86bd7d0849ec..000000000000
--- a/pkgs/applications/misc/keepassx/2.0.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, stdenv, fetchurl, cmake, libgcrypt, qt4, xorg }:
-
-stdenv.mkDerivation rec {
-  pname = "keepassx2";
-  version = "2.0.3";
-
-  src = fetchurl {
-    url = "https://www.keepassx.org/releases/${version}/keepassx-${version}.tar.gz";
-    sha256 = "1ia7cqx9ias38mnffsl7da7g1f66bcbjsi23k49sln0c6spb9zr3";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ libgcrypt qt4 xorg.libXtst ];
-
-  meta = {
-    description = "Qt password manager compatible with its Win32 and Pocket PC versions";
-    homepage = "https://www.keepassx.org/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ qknight ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
deleted file mode 100644
index fd37735c64ce..000000000000
--- a/pkgs/applications/misc/keepassx/community.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qttools
-
-, asciidoctor
-, botan2
-, curl
-, libXi
-, libXtst
-, libargon2
-, libusb1
-, minizip
-, pcsclite
-, pkg-config
-, qrencode
-, qtbase
-, qtmacextras
-, qtsvg
-, qtx11extras
-, readline
-, wrapGAppsHook
-, wrapQtAppsHook
-, zlib
-
-, LocalAuthentication
-
-, withKeePassBrowser ? true
-, withKeePassFDOSecrets ? true
-, withKeePassKeeShare ? true
-, withKeePassNetworking ? true
-, withKeePassSSHAgent ? true
-, withKeePassTouchID ? true
-, withKeePassX11 ? true
-, withKeePassYubiKey ? true
-
-, nixosTests
-}:
-
-stdenv.mkDerivation rec {
-  pname = "keepassxc";
-  version = "2.7.4";
-
-  src = fetchFromGitHub {
-    owner = "keepassxreboot";
-    repo = "keepassxc";
-    rev = version;
-    sha256 = "sha256-amedKK9nplLVJTldeabN3/c+g/QesrdH+qx+rba2/4s=";
-  };
-
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang [
-    "-Wno-old-style-cast"
-    "-Wno-error"
-    "-D__BIG_ENDIAN__=${if stdenv.isBigEndian then "1" else "0"}"
-  ];
-
-  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
-
-  patches = [
-    ./darwin.patch
-  ];
-
-  cmakeFlags = [
-    "-DKEEPASSXC_BUILD_TYPE=Release"
-    "-DWITH_GUI_TESTS=ON"
-    "-DWITH_XC_UPDATECHECK=OFF"
-  ]
-  ++ (lib.optional (!withKeePassX11) "-DWITH_XC_X11=OFF")
-  ++ (lib.optional (withKeePassFDOSecrets && stdenv.isLinux) "-DWITH_XC_FDOSECRETS=ON")
-  ++ (lib.optional (withKeePassYubiKey && stdenv.isLinux) "-DWITH_XC_YUBIKEY=ON")
-  ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
-  ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
-  ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
-  ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    export LC_ALL="en_US.UTF-8"
-    export QT_QPA_PLATFORM=offscreen
-    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
-    # testcli, testgui and testkdbx4 are flaky - skip them all
-    # testautotype on darwin throws "QWidget: Cannot create a QWidget without QApplication"
-    make test ARGS+="-E 'testcli|testgui${lib.optionalString stdenv.isDarwin "|testautotype|testkdbx4"}' --output-on-failure"
-
-    runHook postCheck
-  '';
-
-  nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];
-
-  dontWrapGApps = true;
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '' + lib.optionalString stdenv.isDarwin ''
-    wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
-  '';
-
-  buildInputs = [
-    curl
-    botan2
-    libXi
-    libXtst
-    libargon2
-    minizip
-    pcsclite
-    qrencode
-    qtbase
-    qtsvg
-    readline
-    zlib
-  ]
-  ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) LocalAuthentication
-  ++ lib.optional stdenv.isDarwin qtmacextras
-  ++ lib.optional stdenv.isLinux libusb1
-  ++ lib.optional withKeePassX11 qtx11extras;
-
-  passthru.tests = nixosTests.keepassxc;
-
-  meta = with lib; {
-    description = "Offline password manager with many features.";
-    longDescription = ''
-      A community fork of KeePassX, which is itself a port of KeePass Password Safe.
-      The goal is to extend and improve KeePassX with new features and bugfixes,
-      to provide a feature-rich, fully cross-platform and modern open-source password manager.
-      Accessible via native cross-platform GUI, CLI, has browser integration
-      using the KeePassXC Browser Extension (https://github.com/keepassxreboot/keepassxc-browser)
-    '';
-    homepage = "https://keepassxc.org/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ jonafato turion srapenne ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/misc/keepassx/darwin.patch b/pkgs/applications/misc/keepassx/darwin.patch
deleted file mode 100644
index 1ec7db586363..000000000000
--- a/pkgs/applications/misc/keepassx/darwin.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 74b1a7ff..0a713a32 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -307,6 +307,7 @@ if(MINGW)
-     set(PLUGIN_INSTALL_DIR ".")
-     set(DATA_INSTALL_DIR "share")
- elseif(APPLE AND WITH_APP_BUNDLE)
-+    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
-     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
-     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
-     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
-@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
- 
- if(APPLE)
-     set(CMAKE_MACOSX_RPATH TRUE)
--    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
--    if(NOT MACDEPLOYQT_EXE)
--        message(FATAL_ERROR "macdeployqt is required to build on macOS")
--    endif()
--    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
-     set(MACDEPLOYQT_EXTRA_BINARIES "")
- elseif(WIN32)
-     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
-diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
-index 359c891f..a6a061a3 100644
---- a/src/post_install/CMakeLists.txt
-+++ b/src/post_install/CMakeLists.txt
-@@ -1,7 +1,7 @@
- # The install commands in this subdirectory will be executed after all the install commands in the
- # current scope are ran. It is required for correct functtioning of macdeployqt.
- 
--if(APPLE AND WITH_APP_BUNDLE)
-+if(FALSE)
-     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
-     # _MACDEPLOYQT_EXTRA_BINARIES global property.
-     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/applications/misc/keepassx/default.nix b/pkgs/applications/misc/keepassx/default.nix
deleted file mode 100644
index 0fad28d94d3f..000000000000
--- a/pkgs/applications/misc/keepassx/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchurl, bzip2, qt4, qmake4Hook, libX11, xorgproto, libXtst }:
-
-stdenv.mkDerivation rec {
-  pname = "keepassx";
-  version = "0.4.4";
-
-  src = fetchurl {
-    url = "https://www.keepassx.org/releases/${version}/${pname}-${version}.tar.gz";
-    sha256 = "1i5dq10x28mg7m4c0yacm32xfj4j7imir4ph8x9p0s2ym260c9ry";
-  };
-
-  patches = [ ./random.patch ];
-
-  buildInputs = [ bzip2 qt4 libX11 xorgproto libXtst ];
-
-  nativeBuildInputs = [ qmake4Hook ];
-
-  meta = {
-    description = "Qt password manager compatible with its Win32 and Pocket PC versions";
-    homepage = "https://www.keepassx.org/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ qknight ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/applications/misc/keepassx/random.patch b/pkgs/applications/misc/keepassx/random.patch
deleted file mode 100644
index 0a0b26f6e8c9..000000000000
--- a/pkgs/applications/misc/keepassx/random.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/lib/random.cpp	2014-01-21 21:15:55.829312723 +0000
-+++ b/src/lib/random.cpp	2014-01-21 21:16:36.752535839 +0000
-@@ -28,6 +28,10 @@
- 	#include <wincrypt.h>
- 	#include <QSysInfo>
- #endif
-+#ifndef Q_WS_WIN
-+	#include <sys/types.h>
-+	#include <unistd.h>
-+#endif
- 
- #include <QCryptographicHash>
- #include <QCursor>
diff --git a/pkgs/applications/misc/keepassxc/darwin.patch b/pkgs/applications/misc/keepassxc/darwin.patch
new file mode 100644
index 000000000000..1ec7db586363
--- /dev/null
+++ b/pkgs/applications/misc/keepassxc/darwin.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 74b1a7ff..0a713a32 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -307,6 +307,7 @@ if(MINGW)
+     set(PLUGIN_INSTALL_DIR ".")
+     set(DATA_INSTALL_DIR "share")
+ elseif(APPLE AND WITH_APP_BUNDLE)
++    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
+     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
+     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
+     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
+@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
+ 
+ if(APPLE)
+     set(CMAKE_MACOSX_RPATH TRUE)
+-    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+-    if(NOT MACDEPLOYQT_EXE)
+-        message(FATAL_ERROR "macdeployqt is required to build on macOS")
+-    endif()
+-    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
+     set(MACDEPLOYQT_EXTRA_BINARIES "")
+ elseif(WIN32)
+     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
+index 359c891f..a6a061a3 100644
+--- a/src/post_install/CMakeLists.txt
++++ b/src/post_install/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ # The install commands in this subdirectory will be executed after all the install commands in the
+ # current scope are ran. It is required for correct functtioning of macdeployqt.
+ 
+-if(APPLE AND WITH_APP_BUNDLE)
++if(FALSE)
+     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
+     # _MACDEPLOYQT_EXTRA_BINARIES global property.
+     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
new file mode 100644
index 000000000000..fd37735c64ce
--- /dev/null
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -0,0 +1,135 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qttools
+
+, asciidoctor
+, botan2
+, curl
+, libXi
+, libXtst
+, libargon2
+, libusb1
+, minizip
+, pcsclite
+, pkg-config
+, qrencode
+, qtbase
+, qtmacextras
+, qtsvg
+, qtx11extras
+, readline
+, wrapGAppsHook
+, wrapQtAppsHook
+, zlib
+
+, LocalAuthentication
+
+, withKeePassBrowser ? true
+, withKeePassFDOSecrets ? true
+, withKeePassKeeShare ? true
+, withKeePassNetworking ? true
+, withKeePassSSHAgent ? true
+, withKeePassTouchID ? true
+, withKeePassX11 ? true
+, withKeePassYubiKey ? true
+
+, nixosTests
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keepassxc";
+  version = "2.7.4";
+
+  src = fetchFromGitHub {
+    owner = "keepassxreboot";
+    repo = "keepassxc";
+    rev = version;
+    sha256 = "sha256-amedKK9nplLVJTldeabN3/c+g/QesrdH+qx+rba2/4s=";
+  };
+
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang [
+    "-Wno-old-style-cast"
+    "-Wno-error"
+    "-D__BIG_ENDIAN__=${if stdenv.isBigEndian then "1" else "0"}"
+  ];
+
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
+
+  patches = [
+    ./darwin.patch
+  ];
+
+  cmakeFlags = [
+    "-DKEEPASSXC_BUILD_TYPE=Release"
+    "-DWITH_GUI_TESTS=ON"
+    "-DWITH_XC_UPDATECHECK=OFF"
+  ]
+  ++ (lib.optional (!withKeePassX11) "-DWITH_XC_X11=OFF")
+  ++ (lib.optional (withKeePassFDOSecrets && stdenv.isLinux) "-DWITH_XC_FDOSECRETS=ON")
+  ++ (lib.optional (withKeePassYubiKey && stdenv.isLinux) "-DWITH_XC_YUBIKEY=ON")
+  ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
+  ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
+  ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
+  ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    export LC_ALL="en_US.UTF-8"
+    export QT_QPA_PLATFORM=offscreen
+    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
+    # testcli, testgui and testkdbx4 are flaky - skip them all
+    # testautotype on darwin throws "QWidget: Cannot create a QWidget without QApplication"
+    make test ARGS+="-E 'testcli|testgui${lib.optionalString stdenv.isDarwin "|testautotype|testkdbx4"}' --output-on-failure"
+
+    runHook postCheck
+  '';
+
+  nativeBuildInputs = [ asciidoctor cmake wrapGAppsHook wrapQtAppsHook qttools pkg-config ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '' + lib.optionalString stdenv.isDarwin ''
+    wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
+  '';
+
+  buildInputs = [
+    curl
+    botan2
+    libXi
+    libXtst
+    libargon2
+    minizip
+    pcsclite
+    qrencode
+    qtbase
+    qtsvg
+    readline
+    zlib
+  ]
+  ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) LocalAuthentication
+  ++ lib.optional stdenv.isDarwin qtmacextras
+  ++ lib.optional stdenv.isLinux libusb1
+  ++ lib.optional withKeePassX11 qtx11extras;
+
+  passthru.tests = nixosTests.keepassxc;
+
+  meta = with lib; {
+    description = "Offline password manager with many features.";
+    longDescription = ''
+      A community fork of KeePassX, which is itself a port of KeePass Password Safe.
+      The goal is to extend and improve KeePassX with new features and bugfixes,
+      to provide a feature-rich, fully cross-platform and modern open-source password manager.
+      Accessible via native cross-platform GUI, CLI, has browser integration
+      using the KeePassXC Browser Extension (https://github.com/keepassxreboot/keepassxc-browser)
+    '';
+    homepage = "https://keepassxc.org/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jonafato turion srapenne ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f6267028a4ce..06ab0a7b56cf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -727,8 +727,10 @@ mapAliases ({
   kdecoration-viewer = throw "kdecoration-viewer has been removed from nixpkgs, as there is no upstream activity"; # Added 2020-06-16
   kdiff3-qt5 = throw "'kdiff3-qt5' has been renamed to/replaced by 'kdiff3'"; # Converted to throw 2022-02-22
   keepass-keefox = throw "'keepass-keefox' has been renamed to/replaced by 'keepass-keepassrpc'"; # Converted to throw 2022-02-22
+  keepassx = throw "KeePassX is no longer actively developed. Please consider KeePassXC as a maintained alternative."; # Added 2023-02-17
   keepassx-community = throw "'keepassx-community' has been renamed to/replaced by 'keepassxc'"; # Converted to throw 2022-02-22
   keepassx-reboot = throw "'keepassx-reboot' has been renamed to/replaced by 'keepassx-community'"; # Converted to throw 2022-02-22
+  keepassx2 = throw "KeePassX is no longer actively developed. Please consider KeePassXC as a maintained alternative."; # Added 2023-02-17
   keepassx2-http = throw "'keepassx2-http' has been renamed to/replaced by 'keepassx-reboot'"; # Converted to throw 2022-02-22
   keepnote = throw "keepnote has been removed from nixpkgs, as it is stuck on python2"; # Added 2022-01-01
   kerberos = libkrb5; # moved from top-level 2021-03-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd58fe970659..4197b01995b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29300,9 +29300,7 @@ with pkgs;
 
   karlender = callPackage ../applications/office/karlender { };
 
-  keepassx = callPackage ../applications/misc/keepassx { };
-  keepassx2 = callPackage ../applications/misc/keepassx/2.0.nix { };
-  keepassxc = libsForQt5.callPackage ../applications/misc/keepassx/community.nix {
+  keepassxc = libsForQt5.callPackage ../applications/misc/keepassxc {
     inherit (darwin.apple_sdk_11_0.frameworks) LocalAuthentication;
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
