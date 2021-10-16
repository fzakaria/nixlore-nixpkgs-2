From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] qt6.qtwebengine: git -> tar.xz [DRAFT]
Date: Sat, 16 Oct 2021 14:45:56 +0000
Message-ID: <141883.patch.1f442987cfcb@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/1f442987cfcbea38c117933f1eb0392125f22b0a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            | 33 ---------------
 .../libraries/qt-6/modules/qtwebengine.nix    | 42 +++++++++++++++++--
 2 files changed, 38 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 72ad85b85a7e..2835520921ae 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -45,39 +45,6 @@ let
       };
       version = "5.212.0-alpha4";
     };
-    qtwebengine =
-      let
-        branchName = "6.2.6";
-        rev = "v${branchName}-lts";
-      in
-      {
-        version = "${branchName}-${lib.substring 0 7 rev}";
-
-        src = fetchgit {
-          url = "https://github.com/qt/qtwebengine.git";
-          sha256 = "17bw9yf04zmr9ck5jkrd435c8b03zpf937vn2nwgsr8p78wkg3kr";
-          inherit rev branchName;
-          fetchSubmodules = true;
-          leaveDotGit = true;
-          name = "qtwebengine-${lib.substring 0 7 rev}.tar.gz";
-          postFetch = ''
-            # remove submodule .git directory
-            rm -rf "$out/src/3rdparty/.git"
-
-            # compress to not exceed the 2GB output limit
-            # try to make a deterministic tarball
-            tar -I 'gzip -n' \
-              --sort=name \
-              --mtime=1970-01-01 \
-              --owner=root --group=root \
-              --numeric-owner --mode=go=rX,u+rw,a-s \
-              --transform='s@^@source/@' \
-              -cf temp  -C "$out" .
-            rm -r "$out"
-            mv temp "$out"
-          '';
-        };
-      };
   };
 
   qtModule =
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 2ddc089eb059..a2d7ac916530 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -1,7 +1,9 @@
+# TODO https://github.com/qt/qtwebengine/releases/tag/v6.2.2
+
 { qtModule
-, qtdeclarative, qtlocation, qtwebchannel
+, qtdeclarative, qtwebchannel
 
-, bison, coreutils, flex, git, gperf, ninja, pkg-config, python2, which
+, bison, coreutils, flex, git, gperf, /* ninja, */ cmake, pkg-config, python2, which
 , nodejs, qtbase, perl
 
 , xorg, libXcursor, libXScrnSaver, libXrandr, libXtst
@@ -27,15 +29,40 @@
 
 qtModule {
   pname = "qtwebengine";
-  qtInputs = [ qtdeclarative qtlocation qtwebchannel ];
+  qtInputs = [ qtdeclarative qtwebchannel ];
   nativeBuildInputs = [
-    bison coreutils flex git gperf ninja pkg-config python2 which gn nodejs
+    bison coreutils flex git gperf
+    #ninja
+    cmake
+    pkg-config python2 which gn nodejs
   ] ++ lib.optional stdenv.isDarwin xcbuild;
   doCheck = true;
   outputs = [ "bin" "dev" "out" ];
 
+  cmakeFlags = [ "--trace-expand" ]; # debug
+
   enableParallelBuilding = true;
 
+  # debug: install is failing
+  # splitBuildInstall requires cmake, not ninja
+  splitBuildInstall =
+  let
+    # workaround for splitBuildInstall
+    pname = "qtwebengine";
+    version = "6.2.2";
+    self = { inherit qtbase; };
+    args = { postFixup = ""; };
+  in
+  {
+    # needed to disable rebuild
+    installPhase = ''
+      runHook preInstall
+      cd /build/$sourceRoot/build
+      cmake -P cmake_install.cmake
+      runHook postInstall
+    '';
+  };
+
   # Don’t use the gn setup hook
   dontUseGnConfigure = true;
 
@@ -123,6 +150,13 @@ qtModule {
     if [ -d "$PWD/tools/qmake" ]; then
         QMAKEPATH="$PWD/tools/qmake''${QMAKEPATH:+:}$QMAKEPATH"
     fi
+
+    # TODO verify
+    # locate cmake file /lib/cmake/Qt6Quick/Qt6QuickConfig.cmake
+    # see also: pkgs/applications/graphics/qimgv/default.nix
+    # FIXME qt6: set this automatically when adding buildInputs = [ qtsvg qt5compat ]
+    export LD_LIBRARY_PATH="${qtdeclarative}/lib:$LD_LIBRARY_PATH"
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}"
   '';
 
   qmakeFlags = [ "--" "-system-ffmpeg" ]
