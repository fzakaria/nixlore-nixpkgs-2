From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ghp-import: disable on older Python releases
Date: Mon, 02 May 2022 16:50:21 +0000
Message-ID: <171287.patch.01048fa37c38@nixpkgs.nixlore.dev>
In-Reply-To: <171287@nixpkgs.nixlore.dev>
References: <171287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171287/commits/01048fa37c386a749bf8315422bf9ba4baeca833
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghp-import/default.nix            | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
index f606867c167b..956b1098e33f 100644
--- a/pkgs/development/python-modules/ghp-import/default.nix
+++ b/pkgs/development/python-modules/ghp-import/default.nix
@@ -2,23 +2,31 @@
 , buildPythonPackage
 , fetchPypi
 , python-dateutil
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "ghp-import";
   version = "2.1.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-nFNcTGEZPC34hxIiVn1/1+UBTYNfl9x7dDkGniQT00M=";
   };
 
-  propagatedBuildInputs = [ python-dateutil ];
+  propagatedBuildInputs = [
+    python-dateutil
+  ];
 
   # Does not include any unit tests
   doCheck = false;
 
-  pythonImportsCheck = [ "ghp_import" ];
+  pythonImportsCheck = [
+    "ghp_import"
+  ];
 
   meta = with lib; {
     description = "Copy your docs directly to the gh-pages branch";
