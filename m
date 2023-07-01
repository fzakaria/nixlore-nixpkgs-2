From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.openaiauth: add format
Date: Sat, 01 Jul 2023 17:10:22 +0000
Message-ID: <240950.patch.c370fa7514e1@nixpkgs.nixlore.dev>
In-Reply-To: <240950@nixpkgs.nixlore.dev>
References: <240950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240950/commits/c370fa7514e1dca0ceed6740ab76cc9dc196e248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- Update ordering
---
 .../python-modules/openaiauth/default.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openaiauth/default.nix b/pkgs/development/python-modules/openaiauth/default.nix
index c8f7b29b6f59..68eead616b47 100644
--- a/pkgs/development/python-modules/openaiauth/default.nix
+++ b/pkgs/development/python-modules/openaiauth/default.nix
@@ -1,12 +1,16 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "openaiauth";
   version = "2.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version;
@@ -14,8 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-wmVR+cN/uJ75l62uzmHqpvEcnjzi6CU0kQ2e/5LxkBw=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  propagatedBuildInputs = [
+    requests
+  ];
 
+  # Module has no tests
   doCheck = false;
 
   pythonImportsCheck = [
@@ -23,10 +30,10 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "A Python library for authenticating with the OpenAI API";
-    license = licenses.mit;
-    maintainers = with maintainers; [ realsnick ];
+    description = "Library for authenticating with the OpenAI API";
     homepage = "https://github.com/acheong08/OpenAIAuth";
     changelog = "https://github.com/acheong08/OpenAIAuth/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ realsnick ];
   };
 }
