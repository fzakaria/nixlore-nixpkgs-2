From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.azure-core: 1.24.0 -> 1.24.2
Date: Tue, 26 Jul 2022 11:57:04 +0000
Message-ID: <182963.patch.1833ee0adb96@nixpkgs.nixlore.dev>
In-Reply-To: <182963@nixpkgs.nixlore.dev>
References: <182963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182963/commits/1833ee0adb9625b5bb00321c7c96b7537154f9e1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-core/default.nix     | 23 +++++++------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/azure-core/default.nix b/pkgs/development/python-modules/azure-core/default.nix
index bae168e26dd4..cafef4244302 100644
--- a/pkgs/development/python-modules/azure-core/default.nix
+++ b/pkgs/development/python-modules/azure-core/default.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, buildPythonPackage, fetchpatch, fetchPypi, pythonOlder
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
 , aiodns
 , aiohttp
 , flask
@@ -11,30 +15,19 @@
 , requests
 , six
 , trio
-, typing-extensions
-}:
+, typing-extensions }:
 
 buildPythonPackage rec {
-  version = "1.24.0";
+  version = "1.24.2";
   pname = "azure-core";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "sha256-NFsbBB+q19AgWyDVaX8dDfNEMC56qoUBkFWA/4e9C+U=";
+    sha256 = "sha256-Dzog0kVlm/gfs2cAcKVBDI1KQymNWpgeYtzjkwAKkIQ=";
   };
 
-  patches = [
-    # FIXME: fixes tests with new versions of flask/werkzeug
-    # upstream PR: https://github.com/Azure/azure-sdk-for-python/pull/24450
-    (fetchpatch {
-      url = "https://github.com/Azure/azure-sdk-for-python/commit/fb20b0b985f614bb7bcd84f3f5f6f3105de25fd9.patch";
-      stripLen = 3;
-      sha256 = "sha256-Gt5T/UkQT1yml8bqYbeUpimfOPlmzpN1KKKUnbU9xJw=";
-    })
-  ];
-
   propagatedBuildInputs = [
     requests
     six
