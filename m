From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] emscripten: use yarnSetupHook
Date: Sun, 07 Nov 2021 19:58:16 +0000
Message-ID: <145004.patch.c5e9a656941a@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/c5e9a656941a6bd94c0e79c796a0f2e791b4ed7a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/emscripten/default.nix          | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index c514b86a6c42..efcd8ff84c4c 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -2,7 +2,7 @@
 , jre, binaryen
 , llvmPackages
 , symlinkJoin, makeWrapper, substituteAll
-, mkYarnModules
+, yarnSetupHook, yarn2nix-moretea
 }:
 
 stdenv.mkDerivation rec {
@@ -14,15 +14,6 @@ stdenv.mkDerivation rec {
     paths = with llvmPackages; [ clang-unwrapped clang-unwrapped.lib lld llvm ];
   };
 
-  nodeModules = mkYarnModules {
-    name = "emscripten-node-modules-${version}";
-    inherit pname version;
-    # it is vitally important the the package.json has name and version fields
-    packageJSON = ./package.json;
-    yarnLock = ./yarn.lock;
-    yarnNix = ./yarn.nix;
-  };
-
   src = fetchFromGitHub {
     owner = "emscripten-core";
     repo = "emscripten";
@@ -30,7 +21,7 @@ stdenv.mkDerivation rec {
     rev = version;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper yarnSetupHook ];
   buildInputs = [ nodejs python3 ];
 
   patches = [
@@ -40,6 +31,13 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  prePatch = ''
+    cp ${./yarn.lock} ./yarn.lock
+    chmod u+w yarn.lock
+  '';
+  offlineCache = yarn2nix-moretea.importOfflineCache ./yarn.nix;
+  yarnFlags = yarnSetupHook.defaultYarnFlags;
+
   buildPhase = ''
     runHook preBuild
 
@@ -52,9 +50,6 @@ stdenv.mkDerivation rec {
     sed -i '/^def/!s/root_is_writable()/True/' tools/config.py
     sed -i "/^def check_sanity/a\\  return" tools/shared.py
 
-    # required for wasm2c
-    ln -s ${nodeModules}/node_modules .
-
     echo "EMSCRIPTEN_ROOT = '$out/share/emscripten'" > .emscripten
     echo "LLVM_ROOT = '${llvmEnv}/bin'" >> .emscripten
     echo "NODE_JS = '${nodejs}/bin/node'" >> .emscripten
@@ -85,7 +80,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     for b in em++ em-config emar embuilder.py emcc emcmake emconfigure emmake emranlib emrun emscons emsize; do
       makeWrapper $appdir/$b $out/bin/$b \
-        --set NODE_PATH ${nodeModules}/node_modules \
+        --set NODE_PATH $appdir/node_modules \
         --set EM_EXCLUSIVE_CACHE_ACCESS 1 \
         --set PYTHON ${python3}/bin/python
     done
@@ -108,7 +103,7 @@ stdenv.mkDerivation rec {
     popd
 
     export PYTHON=${python3}/bin/python
-    export NODE_PATH=${nodeModules}/node_modules
+    export NODE_PATH=$appdir/node_modules
     pushd $appdir
     python tests/runner.py test_hello_world
     popd
