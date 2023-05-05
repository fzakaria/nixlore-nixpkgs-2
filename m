From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] pyqtwebengine: fix cross
Date: Fri, 05 May 2023 19:10:37 +0000
Message-ID: <230171.patch.2df05d9437c1@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/2df05d9437c1444263d6a516cecf865bac922c8f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit:

- adds qtwebchannel to deps
- takes sip from buildPackages
---
 pkgs/development/python-modules/pyqtwebengine/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index cc8f715dbbc6..81ab5fd2cba9 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, pythonPackages, pkg-config
-, qmake, qtbase, qtsvg, qtwebengine
+, qmake, qtbase, qtsvg, qtwebengine, qtwebchannel
 , wrapQtAppsHook
 , darwin
+, buildPackages
 }:
 
 let
@@ -29,7 +30,7 @@ in buildPythonPackage rec {
   nativeBuildInputs = [
     pkg-config
     qmake
-    sip
+    buildPackages.python3Packages.sip
     qtbase
     qtsvg
     qtwebengine
@@ -44,6 +45,7 @@ in buildPythonPackage rec {
     qtbase
     qtsvg
     qtwebengine
+    qtwebchannel
   ];
 
   propagatedBuildInputs = [ pyqt5 ];
