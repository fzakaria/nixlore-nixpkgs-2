From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] qt6.qmake2cmake: fix checkInputs TODO rebase fixup to df416a5117
Date: Sat, 16 Oct 2021 14:45:47 +0000
Message-ID: <141883.patch.8f807fc8c567@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/8f807fc8c567c399e943dd65a7d0ce70304404e2
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qmake2cmake.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qmake2cmake.nix b/pkgs/development/libraries/qt-6/qmake2cmake.nix
index 6f1e3feefb29..6566f7d36e56 100644
--- a/pkgs/development/libraries/qt-6/qmake2cmake.nix
+++ b/pkgs/development/libraries/qt-6/qmake2cmake.nix
@@ -3,7 +3,8 @@ sample use
 nixpkgs/pkgs/tools/misc/qarma-for-qt6/default.nix
 */
 
-{ python3
+{ lib
+, python3
 , python3Packages
 , git
 , srcs
@@ -15,9 +16,11 @@ python3Packages.buildPythonPackage rec {
   sourceRoot = "qtbase-everywhere-src-${version}/util/cmake";
 
   propagatedBuildInputs =
-    (with python3Packages; [ pyparsing portalocker sympy pytest ])
+    (with python3Packages; [ pyparsing portalocker sympy ])
     ++ [ git ];
 
+  checkInputs = with python3Packages; [ pytest ];
+
   patchPhase = ''
     mv pro2cmake.py ${pname}
     ln -s ${pname} pro2cmake.py # for tests
