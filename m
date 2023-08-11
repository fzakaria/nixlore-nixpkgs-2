From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.bx-python: update disabled
Date: Fri, 11 Aug 2023 04:46:59 +0000
Message-ID: <248464.patch.8193aa415d44@nixpkgs.nixlore.dev>
In-Reply-To: <248464@nixpkgs.nixlore.dev>
References: <248464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248464/commits/8193aa415d442739a6bd022fff3b38706aadbd7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/bx-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
index 56a8a9a151e9..5fc21676d261 100644
--- a/pkgs/development/python-modules/bx-python/default.nix
+++ b/pkgs/development/python-modules/bx-python/default.nix
@@ -5,7 +5,6 @@
 , numpy
 , cython
 , zlib
-, six
 , python-lzo
 , nose
 }:
@@ -13,7 +12,9 @@
 buildPythonPackage rec {
   pname = "bx-python";
   version = "0.10.0";
-  disabled = pythonOlder "3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "bxlab";
@@ -32,7 +33,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     numpy
-    six
     python-lzo
   ];
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   postInstall = ''
     cp -r scripts/* $out/bin
 
-    # This is a small hack; the test suit uses the scripts which need to
+    # This is a small hack; the test suite uses the scripts which need to
     # be patched. Linking the patched scripts in $out back to the
     # working directory allows the tests to run
     rm -rf scripts
