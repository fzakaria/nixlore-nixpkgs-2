From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.chalice: 1.27.3 -> 1.28.0
Date: Mon, 01 May 2023 20:15:10 +0000
Message-ID: <229359.patch.0b9dd4a1b646@nixpkgs.nixlore.dev>
In-Reply-To: <229359@nixpkgs.nixlore.dev>
References: <229359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229359/commits/0b9dd4a1b646fa9906885dd39da12ecf4c358768
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/chalice/compare/refs/tags/1.27.3...1.28.0

Changelog: https://github.com/aws/chalice/blob/1.28.0/CHANGELOG.rst
---
 .../python-modules/chalice/default.nix        | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 94145c938cb0..d0ced676ed60 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -16,6 +16,7 @@
 , requests
 , setuptools
 , six
+, typing-extensions
 , watchdog
 , websocket-client
 , wheel
@@ -23,21 +24,22 @@
 
 buildPythonPackage rec {
   pname = "chalice";
-  version = "1.27.3";
+  version = "1.28.0";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "aws";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-izzoYxzkaQqcEM5e8BhZeZIxtAGRDNH/qvqwvrx250s=";
+    hash = "sha256-m3pSD4fahBW6Yt/w07Co4fTZD7k6as5cPwoK5QSry6M=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "attrs>=19.3.0,<21.5.0" "attrs" \
       --replace "inquirer>=2.7.0,<3.0.0" "inquirer" \
-      --replace "pip>=9,<22.3" "pip" \
+      --replace "pip>=9,<23.1" "pip" \
   '';
 
   propagatedBuildInputs = [
@@ -51,6 +53,7 @@ buildPythonPackage rec {
     pyyaml
     setuptools
     six
+    typing-extensions
     wheel
     watchdog
   ];
@@ -87,13 +90,20 @@ buildPythonPackage rec {
     # https://github.com/aws/chalice/issues/1850
     "test_resolve_endpoint"
     "test_endpoint_from_arn"
+    # Tests require dist
+    "test_setup_tar_gz_hyphens_in_name"
+    "test_both_tar_gz"
+    "test_both_tar_bz2"
   ];
 
-  pythonImportsCheck = [ "chalice" ];
+  pythonImportsCheck = [
+    "chalice"
+  ];
 
   meta = with lib; {
     description = "Python Serverless Microframework for AWS";
     homepage = "https://github.com/aws/chalice";
+    changelog = "https://github.com/aws/chalice/blob/${version}/CHANGELOG.rst";
     license = licenses.asl20;
     maintainers = with maintainers; [ costrouc ];
   };
