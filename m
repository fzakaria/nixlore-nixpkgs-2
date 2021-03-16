From: "Noah D. Brenowitz" <nbren12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python37Packages.httplib: disable tests on darwin
Date: Tue, 16 Mar 2021 03:16:37 +0000
Message-ID: <116496.patch.c2cb457ebf80@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496/commits/c2cb457ebf80734a7e46ead1d0204e53b358338f
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the tests were failing on Mac OS, and tests were only recently
enabled for this package.
---
 pkgs/development/python-modules/httplib2/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index ce3b3aa1f671..25c227c614e5 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchFromGitHub
 , isPy27
@@ -39,8 +40,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Don't run tests for Python 2.7
-  doCheck = !isPy27;
+  # Don't run tests for Python 2.7 or Darwin
+  # Nearly 50% of the test suite requires local network access
+  # which isn't allowed on sandboxed Darwin builds
+  doCheck = !(isPy27 || stdenv.isDarwin);
   pytestFlagsArray = [ "--ignore python2" ];
   pythonImportsCheck = [ "httplib2" ];
 
