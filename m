From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.fire: switch to pytestCheckHook
Date: Tue, 13 Dec 2022 10:27:04 +0000
Message-ID: <205896.patch.c808ad48e5ac@nixpkgs.nixlore.dev>
In-Reply-To: <205896@nixpkgs.nixlore.dev>
References: <205896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205896/commits/c808ad48e5ac2b6ba3eaa3c4afce35280ebb8ed2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python release
- add pythonImportsCheck
---
 .../python-modules/fire/default.nix           | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fire/default.nix b/pkgs/development/python-modules/fire/default.nix
index c0d213040350..bec959979353 100644
--- a/pkgs/development/python-modules/fire/default.nix
+++ b/pkgs/development/python-modules/fire/default.nix
@@ -5,15 +5,17 @@
 , hypothesis
 , mock
 , python-Levenshtein
-, pytest
+, pytestCheckHook
 , termcolor
-, isPy27
-, enum34
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "fire";
   version = "0.5.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "google";
@@ -22,15 +24,21 @@ buildPythonPackage rec {
     hash = "sha256-cwY1RRNtpAn6LnBASQLTNf4XXSPnfhOa1WgglGEM2/s=";
   };
 
-  propagatedBuildInputs = [ six termcolor ] ++ lib.optional isPy27 enum34;
+  propagatedBuildInputs = [
+    six
+    termcolor
+  ];
 
-  checkInputs = [ hypothesis mock python-Levenshtein pytest ];
+  checkInputs = [
+    hypothesis
+    mock
+    python-Levenshtein
+    pytestCheckHook
+  ];
 
-  # ignore test which asserts exact usage statement, default behavior
-  # changed in python3.8. This can likely be remove >=0.3.1
-  checkPhase = ''
-    py.test -k 'not testInitRequiresFlag'
-  '';
+  pythonImportsCheck = [
+    "fire"
+  ];
 
   meta = with lib; {
     description = "A library for automatically generating command line interfaces";
@@ -52,7 +60,7 @@ buildPythonPackage rec {
         REPL with the modules and variables you'll need already imported
         and created.
     '';
-    homepage "https://github.com/google/python-fire";
+    homepage = "https://github.com/google/python-fire";
     changelog = "https://github.com/google/python-fire/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ leenaars ];
