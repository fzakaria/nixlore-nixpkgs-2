From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] deepin.dtkcore: 2.1.1 -> 5.2.2.3
Date: Tue, 07 Jul 2020 19:36:13 +0000
Message-ID: <92625.patch.aa88848d4e2f@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/aa88848d4e2f61a0a28714124d22a6a731f2fc4b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dtkcore/default.nix | 43 ++++++++++++++++++------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/deepin/dtkcore/default.nix b/pkgs/desktops/deepin/dtkcore/default.nix
index 570b0cc2c11e..fcf6399f715a 100644
--- a/pkgs/desktops/deepin/dtkcore/default.nix
+++ b/pkgs/desktops/deepin/dtkcore/default.nix
@@ -1,56 +1,79 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
+, glib
+, deepin-desktop-base
 , gsettings-qt
+, lshw
 , pythonPackages
 , deepin
 }:
 
 mkDerivation rec {
   pname = "dtkcore";
-  version = "2.1.1";
+  version = "5.2.2.3";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0xdh6mmrv8yr6mjmlwj0fv037parkkwfwlaibcbrskwxqp9iri1y";
+    sha256 = "1w5zclf6vqninwhsmir27aaasrqqhp0gnpq3ipm61b5makflg0k2";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
     pythonPackages.wrapPython
+    glib
     deepin.setupHook
   ];
 
   buildInputs = [
+    deepin-desktop-base
     gsettings-qt
+    lshw
   ];
 
   postPatch = ''
     searchHardCodedPaths  # debugging
 
+    fixPath ${deepin-desktop-base} /etc/deepin-version src/dsysinfo.cpp
+
+    substituteInPlace src/dsysinfo.cpp --replace \"lshw\" \"${lshw}/bin/lshw\"
+
     # Fix shebang
-    sed -i tools/script/dtk-translate.py -e "s,#!env,#!/usr/bin/env,"
+    substituteInPlace tools/script/dtk-translate.py --replace "#!env" "#!/usr/bin/env"
+
+    # Fix paths for other dtk modules (which depends on dtkcore)
+    substituteInPlace dtk_build_config.prf \
+      --replace \
+        'LIB_INSTALL_DIR=$''${QT.dtkcore.libs}' \
+        'LIB_INSTALL_DIR=$$PREFIX/lib' \
+      --replace \
+        'INCLUDE_INSTALL_DIR = $''${QT.dtkcore.includes}/../$$DMODULE_NAME' \
+        'INCLUDE_INSTALL_DIR = $$PREFIX/include/$$LIB_VERSION_NAME/$$DMODULE_NAME'
   '';
 
   qmakeFlags = [
     "DTK_VERSION=${version}"
-    "LIB_INSTALL_DIR=${placeholder "out"}/lib"
     "MKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs"
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
   ];
 
+  preFixup = ''
+    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+  '';
+
   postFixup = ''
-    chmod +x $out/lib/libdtk-${version}/DCore/bin/*.py
-    wrapPythonProgramsIn "$out/lib/libdtk-${version}/DCore/bin" "$out $pythonPath"
+    chmod +x $out/lib/libdtk-*/DCore/bin/*.py
+    wrapPythonProgramsIn $out/lib/libdtk-*/DCore/bin "$out $pythonPath"
+    wrapQtApp $out/lib/libdtk-*/DCore/bin/deepin-os-release
+    wrapQtApp $out/lib/libdtk-*/DCore/bin/dtk-settings
     searchHardCodedPaths $out  # debugging
   '';
 
-  enableParallelBuilding = true;
-
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
   meta = with stdenv.lib; {
