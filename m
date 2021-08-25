From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.parse-type: cleanup
Date: Wed, 25 Aug 2021 08:15:46 +0000
Message-ID: <135646.patch.d0abc6e50b0a@nixpkgs.nixlore.dev>
In-Reply-To: <135646@nixpkgs.nixlore.dev>
References: <135646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135646/commits/d0abc6e50b0a672c7f0fec4a3fd5226ebda73305
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parse-type/default.nix     | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
index b5458cd7eb5e..8faff81880cf 100644
--- a/pkgs/development/python-modules/parse-type/default.nix
+++ b/pkgs/development/python-modules/parse-type/default.nix
@@ -1,7 +1,10 @@
-{ lib, fetchFromGitHub
-, buildPythonPackage, pythonOlder
-, pytest, pytest-runner
-, parse, six, enum34
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, parse
+, pytestCheckHook
+, pythonOlder
+, six
 }:
 
 buildPythonPackage rec {
@@ -14,8 +17,15 @@ buildPythonPackage rec {
     rev = "v${version}";
     sha256 = "sha256-CJroqJIi5DpmR8i1lr8OJ+234615PhpVUsqK91XOT3E=";
   };
-  checkInputs = [ pytest pytest-runner ];
-  propagatedBuildInputs = [ parse six ] ++ lib.optional (pythonOlder "3.4") enum34;
+
+  propagatedBuildInputs = [
+    parse
+    six
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   postPatch = ''
     substituteInPlace pytest.ini \
@@ -25,13 +35,11 @@ buildPythonPackage rec {
       --replace "--junit-xml=build/testing/report.xml" ""
   '';
 
-  checkPhase = ''
-    py.test tests
-  '';
+  pythonImportsCheck = [ "parse_type" ];
 
   meta = with lib; {
-    homepage = "https://github.com/jenisys/parse_type";
     description = "Simplifies to build parse types based on the parse module";
+    homepage = "https://github.com/jenisys/parse_type";
     license = licenses.bsd3;
     maintainers = with maintainers; [ alunduil ];
   };
