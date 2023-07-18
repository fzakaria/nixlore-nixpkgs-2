From: "Evan Goode" <mail@evangoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.tidalapi: 0.7.1 -> 0.7.2
Date: Tue, 18 Jul 2023 01:34:57 +0000
Message-ID: <244085.patch.dbfc38745009@nixpkgs.nixlore.dev>
In-Reply-To: <244085@nixpkgs.nixlore.dev>
References: <244085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244085/commits/dbfc3874500938a7dadf3d9ad585e6e80fb58e7e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes a critical bug; version 0.7.1 has not worked with the
current version of the Tidal API for a couple weeks:
https://github.com/tamland/python-tidal/issues/146

0.7.2 also changes the packaging method from setuptools to pyproject.

(cherry picked from commit b673a2eaeba61b331b475078eb244d9a3a28ecfe)
---
 pkgs/development/python-modules/tidalapi/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 7d9ac9a6044a..87e84a43b916 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -3,19 +3,24 @@
 , buildPythonPackage
 , fetchPypi
 , python-dateutil
+, poetry-core
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.7.1";
-  format = "setuptools";
+  version = "0.7.2";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ttOjw6VXR36QL/GUQXjpPWrE617Bmdt0piUsA4O5W/g=";
+    hash = "sha256-CyyvzhuDB9XgroeP+WPTJIufT3VU9fD6Pg2Q1prB0Mo=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
   propagatedBuildInputs = [
     requests
     python-dateutil
