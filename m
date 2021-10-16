From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] qt6.qtModule: move plugins to $bin output
Date: Sat, 16 Oct 2021 14:45:04 +0000
Message-ID: <141883.patch.0a8b616602a4@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/0a8b616602a4cb6e031697fb926dea530746f951
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 30 ++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 554df04f23f1..c7baafe2f43d 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -4,9 +4,11 @@ let inherit (lib) licenses maintainers platforms; in
 
 { self, srcs, patches }:
 
-args:
+argsRaw:
 
 let
+  # TODO? disable setting args.outputs manually, allow only args.hasPlugins
+  args = { hasPlugins = false; } // argsRaw;
   inherit (args) pname;
   version = args.version or srcs.${pname}.version;
   src = args.src or srcs.${pname}.src;
@@ -19,7 +21,7 @@ mkDerivation (args // {
   nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl cmake ];
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
-  outputs = args.outputs or [ "out" "dev" ];
+  outputs = args.outputs or [ "out" "dev" ] ++ lib.optional args.hasPlugins "bin";
   setOutputFlags = args.setOutputFlags or false;
 
   # FIXME only needed for qt6
@@ -41,6 +43,7 @@ mkDerivation (args // {
   dontWrapQtApps = args.dontWrapQtApps or true;
 
   # TODO verify for qt6: patching of pkgconfig files
+  # TODO test before buildPhase if the module will produce plugins
   postFixup = ''
     if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
         find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
@@ -90,6 +93,29 @@ mkDerivation (args // {
 
     moveQtDevTools
 
+    if [ -d $out/plugins ]; then
+      if [ -z "$bin" ]; then
+        echo 'fatal error: qt module has plugins but no "bin" output'
+        echo 'listing plugins ...'
+        find $out/plugins
+        echo 'listing plugins done'
+        echo 'todo: in qtModule for ${pname}-${version}, set:'
+        echo '  hasPlugins = true;'
+        echo 'or set:'
+        echo '  outputs = [ "out" "dev" "bin" ];'
+        exit 1
+      fi
+      echo "moving plugins to $bin/lib/qt-${self.qtbase.version}/plugins"
+      mkdir -p $bin/lib/qt-${self.qtbase.version}
+      mv $out/plugins $bin/lib/qt-${self.qtbase.version}
+    elif [ -n "$bin" ]; then
+      echo 'fatal error: qt module has no plugins but "bin" output'
+      echo 'todo: in qtModule for ${pname}-${version}, remove:'
+      echo '  hasPlugins = true;'
+      echo 'or remove:'
+      echo '  outputs = [ "out" "dev" "bin" ];'
+    fi
+
     ${args.postFixup or ""}
   '';
 
