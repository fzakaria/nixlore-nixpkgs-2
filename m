From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ujson: 4.2.0 -> 4.3.0
Date: Mon, 22 Nov 2021 15:03:13 +0000
Message-ID: <147006.patch.5837688b4dce@nixpkgs.nixlore.dev>
In-Reply-To: <147006@nixpkgs.nixlore.dev>
References: <147006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147006/commits/5837688b4dce4e4ce93c3216aa9fe75d0af42aed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ujson/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ujson/default.nix b/pkgs/development/python-modules/ujson/default.nix
index 70e676f6b2cc..650ad144ec6b 100644
--- a/pkgs/development/python-modules/ujson/default.nix
+++ b/pkgs/development/python-modules/ujson/default.nix
@@ -9,12 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ujson";
-  version = "4.2.0";
-  disabled = isPyPy || pythonOlder "3.5";
+  version = "4.3.0";
+  format = "setuptools";
+
+  disabled = isPyPy || pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "fffe509f556861c7343c6cba57ed05fe7bcf4b48a934a5b946ccb45428cf8883";
+    sha256 = "sha256-uu5W7KNctfvgLCi9nAk2vkGpb6XAgS2dS37etcPVaKA=";
   };
 
   nativeBuildInputs = [
@@ -25,7 +27,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "ujson" ];
+  pythonImportsCheck = [
+    "ujson"
+  ];
 
   meta = with lib; {
     description = "Ultra fast JSON encoder and decoder for Python";
