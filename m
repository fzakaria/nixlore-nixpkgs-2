From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: switch to using qt5
Date: Thu, 10 Aug 2023 14:38:53 +0000
Message-ID: <248367.patch.69f821c19401@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367/commits/69f821c194012eec98c19243de1b98da5df4ad68
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/248357

I'm unsure if the issue is with nixpkgs pyqt6 packaging, or if the issue
is an upstream one.

Either way, we're able to get working preferences by switching back to
qt5, and upstream supports both qt5 and qt6 still, so this seems like a
reasonable path to take.

We can tackle getting qt6 working if it's still broken whenever upstream
or nixpkgs drops qt5 support.
---
 pkgs/games/anki/default.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 299897afda49..455dd1e3dd1c 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -13,7 +13,7 @@
 , nodejs-slim
 , protobuf
 , python3
-, qt6
+, qt5
 , rsync
 , rustPlatform
 , writeShellScriptBin
@@ -139,19 +139,19 @@ python3.pkgs.buildPythonApplication {
     cargo
     rustPlatform.cargoSetupHook
     ninja
-    qt6.wrapQtAppsHook
+    qt5.wrapQtAppsHook
     rsync
   ] ++ lib.optional stdenv.isDarwin swift;
   nativeCheckInputs = with python3.pkgs; [ pytest mock astroid  ];
 
   buildInputs = [
-    qt6.qtbase
-  ] ++ lib.optional stdenv.isLinux qt6.qtwayland;
+    qt5.qtbase
+  ] ++ lib.optional stdenv.isLinux qt5.qtwayland;
   propagatedBuildInputs = with python3.pkgs; [
     # This rather long list came from running:
-    #    grep --no-filename -oE "^[^ =]*" python/{requirements.base.txt,requirements.bundle.txt,requirements.qt6_4.txt} | \
-    #      sort | uniq | grep -v "^#$"
-    # in their repo at the git tag for this version
+    # grep --no-filename -oE "^[^ =]*" python/requirements.base.txt python/requirements.bundle.txt python/requirements.qt5_15.txt | \
+    #    sort | uniq | grep -v "^#$"
+    # in their repo at anki git tag 2.1.61
     # There's probably a more elegant way, but the above extracted all the
     # names, without version numbers, of their python dependencies. The hope is
     # that nixpkgs versions are "close enough"
@@ -176,15 +176,16 @@ python3.pkgs.buildPythonApplication {
     pep517
     python3.pkgs.protobuf
     pyparsing
-    pyqt6
-    pyqt6-sip
-    pyqt6-webengine
+    pyqt5
+    pyqt5_sip
+    pyqtwebengine
     pyrsistent
     pysocks
     requests
     send2trash
     six
     soupsieve
+    tomli
     urllib3
     waitress
     werkzeug
