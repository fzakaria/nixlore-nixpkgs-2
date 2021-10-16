From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] qt6.qtbase: actually fix qmake TODO fixup a562e71a
Date: Sat, 16 Oct 2021 14:45:52 +0000
Message-ID: <141883.patch.1eaa7814d181@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/1eaa7814d18173829d4aa835c64c68c126a1a80b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtbase.nix         | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 58b5ff797e35..e062d38ce208 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -271,6 +271,7 @@ qtbaseDrv = stdenv.mkDerivation rec {
   qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
   qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
+  # FIXME qtDocPrefix is not used, docs are installed to share/doc/{config,global}
 
   # debug ninja: ninjaFlags = [ "-d" "explain" ];
 
@@ -764,6 +765,8 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
   nativeBuildInputs = qtbaseDrv.nativeBuildInputs;
   inherit (qtbaseDrv) preHook fix_qt_builtin_paths fix_qt_module_paths; # fixQtModulePaths fixQtBuiltinPaths moveQtDevTools
   inherit (qtbaseDrv) pname version outputs;
+  # TODO inherit all attributes of qtbaseDrv?
+  # also: qtPluginPrefix ...
 
   # pname must have same length in both qtbaseDrv and qtbase, so binary patching is less risky
   src = qtbaseDrv.out;
@@ -1086,21 +1089,35 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
     echo "verify that all _IMPORT_PREFIX are replaced done"
     )
 
-    # .* = $$[QT_HOST_DATA/get] -> $dev
-    sed -i -E 's,^(QMAKE_QT_CONFIG) = .*/(mkspecs/qconfig.pri)$,\1 = '$dev'/\2,' $dev/mkspecs/features/qt_config.prf
-
+    # TODO generate qt.conf from buildInputs -> qmake -qtconf /path/to/qt.conf
+    # Qml2Imports is provided by qtdeclarative
     echo "writing $dev/bin/qt.conf"
     cat >$dev/bin/qt.conf <<EOF
+    ; https://doc.qt.io/qt-6/qt-conf.html
+    ; https://wiki.qt.io/Qmake_properties
     [Paths]
+    ; must set Prefix to set other paths
     Prefix = $out
+    HostPrefix = $out
+    Libraries = $out/lib
+    LibraryExecutables = $out/libexec
+    ; fix qmake error: Could not find feature thread
+    ; Data has mkspecs
+    Data = $dev
+    HostData = $dev
+    ArchData = $dev
     Binaries = $dev/bin
     Headers = $dev/include
-    Plugins = $bin/$qtPluginPrefix
-    Qml2Imports = $bin/$qtQmlPrefix
-    Documentation = $dev/$qtDocPrefix
+    Plugins = $bin/${qtbaseDrv.qtPluginPrefix}
+    Documentation = $out/${qtbaseDrv.qtDocPrefix}
+    ; Qml2Imports = (provided by qtdeclarative)
     EOF
 
-    echo "cached build: qtbaseDrv = ${qtbaseDrv}"
+    echo "moving docs to $out/${qtbaseDrv.qtDocPrefix}"
+    mkdir $out/${qtbaseDrv.qtDocPrefix}
+    mv $out/share/doc/* $out/${qtbaseDrv.qtDocPrefix} || true
+
+    echo "used cached build: qtbaseDrv = ${qtbaseDrv}"
 
     echo "out = $out"
     echo "bin = $bin"
