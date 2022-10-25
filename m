From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.cpyparsing: disable on older Python releases
Date: Tue, 25 Oct 2022 20:59:43 +0000
Message-ID: <197793.patch.073a01cc0b3d@nixpkgs.nixlore.dev>
In-Reply-To: <197793@nixpkgs.nixlore.dev>
References: <197793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197793/commits/073a01cc0b3d6fe57de2e493efc8b64fc3e6dba4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/cpyparsing/default.nix     | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cpyparsing/default.nix b/pkgs/development/python-modules/cpyparsing/default.nix
index 79121ee79830..b41ddf71da9c 100644
--- a/pkgs/development/python-modules/cpyparsing/default.nix
+++ b/pkgs/development/python-modules/cpyparsing/default.nix
@@ -1,25 +1,41 @@
-{ lib, buildPythonPackage, fetchFromGitHub, cython, pexpect, python }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cython
+, pexpect
+, python
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "cpyparsing";
   version = "2.4.7.1.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "evhub";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-cb0Lx+S9WnPa9veHJaYEU7pFCtB6pG/GKf4HK/UbmtU=";
+    hash = "sha256-cb0Lx+S9WnPa9veHJaYEU7pFCtB6pG/GKf4HK/UbmtU=";
   };
 
   nativeBuildInputs = [ cython ];
 
   checkInputs = [ pexpect ];
 
-  checkPhase = "${python.interpreter} tests/cPyparsing_test.py";
+  checkPhase = ''
+    ${python.interpreter} tests/cPyparsing_test.py
+  '';
+
+  pythonImportsCheck = [
+    "cPyparsing"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/evhub/cpyparsing";
     description = "Cython PyParsing implementation";
+    homepage = "https://github.com/evhub/cpyparsing";
     license = licenses.asl20;
     maintainers = with maintainers; [ fabianhjr ];
   };
