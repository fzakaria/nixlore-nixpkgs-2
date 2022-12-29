From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.holidays: 0.17.2 -> 0.18
Date: Thu, 29 Dec 2022 15:17:28 +0000
Message-ID: <208244.patch.1448b8f7a29b@nixpkgs.nixlore.dev>
In-Reply-To: <208244@nixpkgs.nixlore.dev>
References: <208244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208244/commits/1448b8f7a29bc208df83294b15de07b705761ef0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dr-prodigy/python-holidays/releases/tag/v.0.18
---
 pkgs/development/python-modules/holidays/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index c163ae26a9e7..b9ac7ea4dbdb 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "holidays";
-  version = "0.17.2";
+  version = "0.18";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EWBFNfZq2dj4TlHBcQKWDof8OBn4RESvaLHrh1aGZjA=";
+    hash = "sha256-6U2dNTb/Gipw1tL1bLBV65qV0LmjpfuBuej5024zN4k=";
   };
 
   propagatedBuildInputs = [
@@ -36,6 +36,10 @@ buildPythonPackage rec {
     "holidays"
   ];
 
+  disabledTestPaths = [
+    "test/test_imports.py"
+  ];
+
   meta = with lib; {
     description = "Generate and work with holidays in Python";
     homepage = "https://github.com/dr-prodigy/python-holidays";
