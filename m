From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] qt6.qtbase: fix configureFlags
Date: Sat, 16 Oct 2021 14:45:42 +0000
Message-ID: <141883.patch.e37964119761@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/e379641197610ed356628f622be32047533a3ec2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 99f566b7dd0a..24100dda7e63 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -398,15 +398,13 @@ qtbaseDrv = stdenv.mkDerivation rec {
     ''-${if libmysqlclient != null then "plugin" else "no"}-sql-mysql''
     ''-${if postgresql != null then "plugin" else "no"}-sql-psql''
 
-    "-make libs"
-    "-make tools"
+    "-make" "libs"
+    "-make" "tools"
     # TODO maybe remove examples + tests
     # FIXME? write examples + tests to qtbase-everywhere-src-6.2.0/build/
     # currently in
     # qtbase-everywhere-src-6.2.0/examples
     # qtbase-everywhere-src-6.2.0/tests
-    "-make examples"
-    "-make tests"
     /*
     FIXME tests are not working / missing
     qtbase-everywhere-src-6.2.0/build/CMakeCache.txt
@@ -414,8 +412,8 @@ qtbaseDrv = stdenv.mkDerivation rec {
     FEATURE_testlib:BOOL=ON
     QT_BUILD_TESTS_BY_DEFAULT:BOOL=ON
     */
-    ''-${lib.optionalString (!buildExamples) "no"}make examples''
-    ''-${lib.optionalString (!buildTests) "no"}make tests''
+    ''-${lib.optionalString (!buildExamples) "no"}make'' "examples"
+    ''-${lib.optionalString (!buildTests) "no"}make'' "tests"
   ] ++ (
     if stdenv.isDarwin then [
       "-platform macx-clang"
