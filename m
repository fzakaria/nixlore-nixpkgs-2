From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] python3Packages.reolink-aio: 0.2.2 -> 0.3.1
Date: Wed, 01 Feb 2023 23:23:36 +0000
Message-ID: <214070.patch.4f9b60ea65a1@nixpkgs.nixlore.dev>
In-Reply-To: <214070@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070/commits/4f9b60ea65a14ea98291dba2eb8270182cdf421d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/starkillerOG/reolink_aio/releases/tag/0.2.3
https://github.com/starkillerOG/reolink_aio/releases/tag/0.3.0
https://github.com/starkillerOG/reolink_aio/releases/tag/0.3.1
---
 .../python-modules/reolink-aio/default.nix    | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index c88ec54643fa..3ec6a5e18335 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "reolink-aio";
-  version = "0.2.2";
+  version = "0.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -20,26 +20,27 @@ buildPythonPackage rec {
     owner = "starkillerOG";
     repo = "reolink_aio";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-rHiKwr720aTpkem8urnK9TP5CkHCEOHdeBp00rhlitI=";
+    hash = "sha256-XFqZ/5eK7cYPNsWNFu8UlJfMe28qSZNFrtozB80ZcNM=";
   };
 
+  postPatch = ''
+    # Packages in nixpkgs is different than the module name
+    substituteInPlace setup.py \
+      --replace "ffmpeg" "ffmpeg-python"
+  '';
   propagatedBuildInputs = [
     aiohttp
     ffmpeg-python
     requests
   ];
 
+  doCheck = false; # all testse require a network device
+
   nativeCheckInputs = [
     aiounittest
     pytestCheckHook
   ];
 
-  postPatch = ''
-    # Packages in nixpkgs is different than the module name
-    substituteInPlace setup.py \
-      --replace "ffmpeg" "ffmpeg-python"
-  '';
-
   pytestFlagsArray = [
     "tests/test.py"
   ];
@@ -51,7 +52,9 @@ buildPythonPackage rec {
     "test3_images"
     "test4_properties"
     "test_succes"
+    "test_wrong_host"
     "test_wrong_password"
+    "test_wrong_user"
   ];
 
   pythonImportsCheck = [
