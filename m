From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] qt6.qtModule: update cmake patching
Date: Sat, 16 Oct 2021 14:45:41 +0000
Message-ID: <141883.patch.9c69ff5cc90c@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/9c69ff5cc90c569b4f0988bda4f6880c9baac1a6
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 25 ++++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index f6030cdbff24..fa6a26600da8 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -62,6 +62,7 @@ drv1 = mkDerivation (args // {
 
   # TODO verify for qt6: patching of pkgconfig files
   # TODO test before buildPhase if the module will produce plugins
+  # FIXME cycle error: mv $out/plugins $bin/lib/qt-${self.qtbase.version}
   postFixup = ''
     if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
         find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
@@ -74,8 +75,6 @@ drv1 = mkDerivation (args // {
 
     # TODO refactor. same code in qtbase.nix and qtModule.nix
     echo "patching output paths in cmake files ..."
-    (
-    cd $dev/lib/cmake
     moduleNAME="${lib.toUpper pname}"
     outEscaped=$(echo $out | sed 's,/,\\/,g')
     devEscaped=$(echo $dev | sed 's,/,\\/,g')
@@ -98,6 +97,7 @@ drv1 = mkDerivation (args // {
     s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
     s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake ...
     s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
+    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?qml/\\\''${_''${moduleNAME}_NIX_OUT}\/qml/g;"
     s+="s/set\(_IMPORT_PREFIX\)"
     s+="/set(_''${moduleNAME}_NIX_OUT)"
     s+="\nset(_''${moduleNAME}_NIX_DEV)"
@@ -119,21 +119,11 @@ drv1 = mkDerivation (args // {
     perlRegex="$s"
 
     echo "debug: perlRegex = $perlRegex"
-    find . -name '*.cmake' -exec perl -00 -p -i -e "$perlRegex" '{}' \;
+    find $dev/lib/cmake -name '*.cmake' -exec perl -00 -p -i -e "$perlRegex" '{}' \;
     echo "rc of find = $?" # zero when perl returns nonzero?
     # FIXME catch errors from perl: find -> xargs
     echo "patching output paths in cmake files done"
 
-    echo "verify that all _IMPORT_PREFIX are replaced ..."
-    matches="$(find . -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
-    if [ -n "$matches" ]; then
-      echo "fatal: _IMPORT_PREFIX was not replaced in:"
-      echo "$matches"
-      exit 1
-    fi
-    echo "verify that all _IMPORT_PREFIX are replaced done"
-    )
-
     moveQtDevTools
 
     if [ -d $out/plugins ]; then
@@ -156,6 +146,15 @@ drv1 = mkDerivation (args // {
     fi
 
     ${args.postFixup or ""}
+
+    echo "verify that all _IMPORT_PREFIX are replaced ..."
+    matches="$(find $dev/lib/cmake -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
+    if [ -n "$matches" ]; then
+      echo "fatal: _IMPORT_PREFIX was not replaced in:"
+      echo "$matches"
+      exit 1
+    fi
+    echo "verify that all _IMPORT_PREFIX are replaced done"
   '';
 
   meta = with lib; {
