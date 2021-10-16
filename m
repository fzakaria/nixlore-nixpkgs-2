From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] qt6.qtbase: cache buildPhaseResult to help debugging
Date: Sat, 16 Oct 2021 14:44:53 +0000
Message-ID: <141883.patch.4dcaf0e4ded7@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4dcaf0e4ded77258be795f11dfc16e6a41396304
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtbase.nix         | 38 +++++++++++++++----
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index c16be671b605..b25ecec70c94 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -58,10 +58,14 @@ let
   compareVersion = v: builtins.compareVersions version v;
   qmakeCacheName = ".qmake.stash";
   debugSymbols = debug || developerBuild;
-in
 
-stdenv.mkDerivation {
-  pname = "qtbase";
+  cacheBuildPhaseResult = true; # save the result of buildPhase in a separate derivation
+  # make easier to debug postInstall, postFixup
+
+pnameBase = "qtbase";
+
+qtbaseDrv = stdenv.mkDerivation {
+  pname = if cacheBuildPhaseResult then "${pnameBase}-buildPhaseResult" else pnameBase;
   inherit qtCompatVersion src version;
   debug = debugSymbols;
   # note: git repo: git://code.qt.io/qt/qtbase.git
@@ -146,7 +150,7 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = if cacheBuildPhaseResult then [ "out" ] else [ "bin" "dev" "out" ];
 
   inherit patches;
 
@@ -397,9 +401,14 @@ stdenv.mkDerivation {
     ]
   );
 
+  cmakeFlags = if cacheBuildPhaseResult then [ "-DINSTALL_COMMAND=:" ] else [ ];
+
   # Move selected outputs.
   # TODO dont install $out/mkspecs in the first place
-  preInstall = ''
+  preInstall = if cacheBuildPhaseResult then ''
+    cd ..
+    cp -r . $out
+  '' else ''
     echo preInstall 0
     echo find plugins folder
     find . -name plugins
@@ -433,7 +442,7 @@ stdenv.mkDerivation {
 
   # Move selected outputs.
   # TODO dont install $out/mkspecs in the first place
-  postInstall = ''
+  postInstall = if cacheBuildPhaseResult then ":" else ''
     echo postInstall 1
 
     # FIXME why is this both in pre and post install?
@@ -464,7 +473,7 @@ stdenv.mkDerivation {
   ];
 
   # cwd is /build/qtbase*/build
-  postFixup = ''
+  postFixup = if cacheBuildPhaseResult then ":" else ''
     #set -o xtrace # debug
 
     echo postFixup 1
@@ -531,4 +540,19 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ qknight ttuegel periklis bkchr ];
     platforms = platforms.unix;
   };
+};
+
+in
+
+if !cacheBuildPhaseResult then qtbaseDrv
+else stdenv.mkDerivation {
+  # TODO install qtbaseDrv
+  buildInputs = [ qtbaseDrv ];
+  pname = pnameBase;
+  version = qtbaseDrv.version;
+  outputs = [ "bin" "dev" "out" ];
+  buildPhase = ''
+    echo TODO qtbaseDrv ${qtbaseDrv}
+    exit 1
+  '';
 }
