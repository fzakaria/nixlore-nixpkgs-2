From: =?utf-8?q?Joel_H=C3=B6ner?= <athre0z@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitoolPackages.new-engine: A62 -> A71
Date: Wed, 28 Jun 2023 21:52:55 +0000
Message-ID: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
In-Reply-To: <240420@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420/commits/c570df851d69504e4383235b2ed382dbcd991beb
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit upgrades uefiToolPackages.new-engine to the latest version
as of writing. Version A68 is now using Qt6 and no longer comes with
a custom build script, so the build logic compared to the old-engine
variant has become sufficiently divergent that I decided that it would
be easier to split them into two entirely different derivations.

Additionally, I:

- added myself as a maintainer
- added a patch that allows the new-engine variant to build on Darwin
- correctly set `mainProgram` in the old-engine variant
---
 .../system/uefitool/bundle-destination.patch  | 17 ++++++
 pkgs/tools/system/uefitool/common.nix         | 57 -------------------
 pkgs/tools/system/uefitool/new-engine.nix     | 38 +++++++++++++
 pkgs/tools/system/uefitool/old-engine.nix     | 48 ++++++++++++++++
 pkgs/tools/system/uefitool/variants.nix       | 27 ++-------
 5 files changed, 107 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/tools/system/uefitool/bundle-destination.patch
 delete mode 100644 pkgs/tools/system/uefitool/common.nix
 create mode 100644 pkgs/tools/system/uefitool/new-engine.nix
 create mode 100644 pkgs/tools/system/uefitool/old-engine.nix

diff --git a/pkgs/tools/system/uefitool/bundle-destination.patch b/pkgs/tools/system/uefitool/bundle-destination.patch
new file mode 100644
index 000000000000..1087d497ba70
--- /dev/null
+++ b/pkgs/tools/system/uefitool/bundle-destination.patch
@@ -0,0 +1,17 @@
+---
+ UEFITool/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/UEFITool/CMakeLists.txt b/UEFITool/CMakeLists.txt
+index aef60d0..98723ac 100644
+--- a/UEFITool/CMakeLists.txt
++++ b/UEFITool/CMakeLists.txt
+@@ -143,4 +143,4 @@ IF(UNIX AND (NOT APPLE) AND (NOT CYGWIN))
+  INSTALL(FILES uefitool.desktop DESTINATION share/applications)
+ ENDIF()
+ 
+-INSTALL(TARGETS UEFITool BUNDLE DESTINATION "/Applications" )
++INSTALL(TARGETS UEFITool BUNDLE DESTINATION "Applications" )
+-- 
+2.40.1
+
diff --git a/pkgs/tools/system/uefitool/common.nix b/pkgs/tools/system/uefitool/common.nix
deleted file mode 100644
index fa8da1a9ac8a..000000000000
--- a/pkgs/tools/system/uefitool/common.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  version,
-  sha256,
-  installFiles,
-}:
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  qtbase,
-  qmake,
-  cmake,
-  zip,
-}:
-
-mkDerivation rec {
-  passthru = {
-    inherit version;
-    inherit sha256;
-    inherit installFiles;
-  };
-  pname = "uefitool";
-  inherit version;
-
-  src = fetchFromGitHub {
-    inherit sha256;
-    owner = "LongSoft";
-    repo = pname;
-    rev = version;
-  };
-
-  buildInputs = [ qtbase ];
-  nativeBuildInputs = [
-    qmake
-    cmake
-    zip
-  ];
-
-  dontConfigure = true;
-  buildPhase = ''
-    bash unixbuild.sh
-  '';
-
-  installPhase = ''
-    mkdir -p "$out"/bin
-    cp ${lib.concatStringsSep " " installFiles} "$out"/bin
-  '';
-
-  meta = with lib; {
-    description = "UEFI firmware image viewer and editor";
-    homepage = "https://github.com/LongSoft/uefitool";
-    license = licenses.bsd2;
-    maintainers = [ ];
-    # uefitool supposedly works on other platforms, but their build script only works on linux in nixpkgs
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
new file mode 100644
index 000000000000..a7d908493728
--- /dev/null
+++ b/pkgs/tools/system/uefitool/new-engine.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qtbase,
+  cmake,
+  wrapQtAppsHook,
+  zip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uefitool";
+  version = "A71";
+
+  src = fetchFromGitHub {
+    hash = "sha256-NRlrKm5+eED6oyvFRSEhn0EUbMsPJtuFAyv3vgY/IUI=";
+    owner = "LongSoft";
+    repo = "uefitool";
+    tag = finalAttrs.version;
+  };
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [
+    cmake
+    zip
+    wrapQtAppsHook
+  ];
+  patches = lib.optionals stdenv.isDarwin [ ./bundle-destination.patch ];
+
+  meta = {
+    description = "UEFI firmware image viewer and editor";
+    homepage = "https://github.com/LongSoft/uefitool";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ athre0z ];
+    platforms = lib.platforms.unix;
+    mainProgram = "uefitool";
+  };
+})
diff --git a/pkgs/tools/system/uefitool/old-engine.nix b/pkgs/tools/system/uefitool/old-engine.nix
new file mode 100644
index 000000000000..ba22a2348cc1
--- /dev/null
+++ b/pkgs/tools/system/uefitool/old-engine.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  mkDerivation,
+  fetchFromGitHub,
+  qtbase,
+  qmake,
+  cmake,
+  zip,
+}:
+
+mkDerivation rec {
+  pname = "uefitool";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    hash = "sha256-StqrOMsKst2X2yQQ/Xl7iLAuA4QXEOyj2KtE7ZtoUNg=";
+    owner = "LongSoft";
+    repo = "uefitool";
+    tag = version;
+  };
+
+  buildInputs = [ qtbase ];
+  nativeBuildInputs = [
+    qmake
+    cmake
+    zip
+  ];
+
+  dontConfigure = true;
+  buildPhase = ''
+    bash unixbuild.sh
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"/bin
+    cp UEFITool UEFIReplace/UEFIReplace UEFIPatch/UEFIPatch "$out"/bin
+  '';
+
+  meta = {
+    description = "UEFI firmware image viewer and editor";
+    homepage = "https://github.com/LongSoft/uefitool";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ athre0z ];
+    # uefitool supposedly works on other platforms, but their build script only works on linux in nixpkgs
+    platforms = lib.platforms.linux;
+    mainProgram = "UEFITool";
+  };
+}
diff --git a/pkgs/tools/system/uefitool/variants.nix b/pkgs/tools/system/uefitool/variants.nix
index 851338497472..173113e1ca66 100644
--- a/pkgs/tools/system/uefitool/variants.nix
+++ b/pkgs/tools/system/uefitool/variants.nix
@@ -1,24 +1,5 @@
-{ libsForQt5 }:
-let
-  common = opts: libsForQt5.callPackage (import ./common.nix opts) { };
-in
-rec {
-  new-engine = common {
-    version = "A62";
-    sha256 = "sha256-U89j0BV57luv1c9hoYJtisKLxFezuaGFokZ29/NJ0xg=";
-    installFiles = [
-      "build/UEFITool/UEFITool"
-      "build/UEFIFind/UEFIFind"
-      "build/UEFIExtract/UEFIExtract"
-    ];
-  };
-  old-engine = common rec {
-    version = "0.28.0";
-    sha256 = "1n2hd2dysi5bv2iyq40phh1jxc48gdwzs414vfbxvcharcwapnja";
-    installFiles = [
-      "UEFITool"
-      "UEFIReplace/UEFIReplace"
-      "UEFIPatch/UEFIPatch"
-    ];
-  };
+{ libsForQt5, qt6Packages }:
+{
+  new-engine = qt6Packages.callPackage ./new-engine.nix { };
+  old-engine = libsForQt5.callPackage ./old-engine.nix { };
 }
