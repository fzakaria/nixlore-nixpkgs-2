From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python310Packages.karton-classifier: 1.3.0 -> 1.4.0
Date: Mon, 08 Aug 2022 14:49:10 +0000
Message-ID: <185673.patch.8f39ebbaf98a@nixpkgs.nixlore.dev>
In-Reply-To: <185673@nixpkgs.nixlore.dev>
References: <185673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185673/commits/8f39ebbaf98abfa39880714278d95cfe4f6dffc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karton-classifier/default.nix             | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 8195632bdfd4..bcf4b075dfaf 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -10,7 +10,8 @@
 
 buildPythonPackage rec {
   pname = "karton-classifier";
-  version = "1.2.0";
+  version = "1.4.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -18,7 +19,7 @@ buildPythonPackage rec {
     owner = "CERT-Polska";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-AG2CtNMgXYfbdlOqB1ZdjMT8H67fsSMXTgiFg6K41IQ=";
+    hash = "sha256-TRmAin0TAOIwR5EBMwTOJ9QaHO+mOx/eAjgqvyQZDj4=";
   };
 
   propagatedBuildInputs = [
@@ -27,17 +28,25 @@ buildPythonPackage rec {
     python-magic
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "chardet==3.0.4" "chardet" \
       --replace "python-magic==0.4.18" "python-magic"
   '';
 
-  checkInputs = [
-    pytestCheckHook
+  pythonImportsCheck = [
+    "karton.classifier"
   ];
 
-  pythonImportsCheck = [ "karton.classifier" ];
+  disabledTests = [
+    # Tests expecting results from a different version of libmagic
+    "test_process_archive_ace"
+    "test_process_runnable_win32_lnk"
+  ];
 
   meta = with lib; {
     description = "File type classifier for the Karton framework";
