From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.awacs: add changelog to meta
Date: Sun, 18 Dec 2022 08:03:43 +0000
Message-ID: <206669.patch.f81e05bfe239@nixpkgs.nixlore.dev>
In-Reply-To: <206669@nixpkgs.nixlore.dev>
References: <206669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206669/commits/f81e05bfe239fabeaafed819277caf9906df14fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awacs/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
index 666e31cc6fdf..54e7b32825fe 100644
--- a/pkgs/development/python-modules/awacs/default.nix
+++ b/pkgs/development/python-modules/awacs/default.nix
@@ -3,8 +3,6 @@
 , fetchPypi
 , pythonOlder
 , python
-
-  # python dependencies
 , typing-extensions
 }:
 
@@ -27,12 +25,15 @@ buildPythonPackage rec {
     ${python.interpreter} -m unittest discover
   '';
 
-  pythonImportsCheck = [ "awacs" ];
+  pythonImportsCheck = [
+    "awacs"
+  ];
 
   meta = with lib; {
     description = "AWS Access Policy Language creation library";
-    maintainers = with maintainers; [ jlesquembre ];
-    license = licenses.bsd2;
     homepage = "https://github.com/cloudtools/awacs";
+    changelog = "https://github.com/cloudtools/awacs/blob/${version}/CHANGELOG.md";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ jlesquembre ];
   };
 }
