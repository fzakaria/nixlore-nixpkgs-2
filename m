From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.timezonefinder: update dependencies
Date: Thu, 19 Jan 2023 20:13:02 +0000
Message-ID: <211643.patch.586a2865866b@nixpkgs.nixlore.dev>
In-Reply-To: <211643@nixpkgs.nixlore.dev>
References: <211643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211643/commits/586a2865866baebf1eb54b2053ff7918aeeee0f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timezonefinder/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
index c747cac05c02..d5ad9696a427 100644
--- a/pkgs/development/python-modules/timezonefinder/default.nix
+++ b/pkgs/development/python-modules/timezonefinder/default.nix
@@ -1,12 +1,14 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, cffi
 , h3
 , numba
 , numpy
 , poetry-core
 , pytestCheckHook
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -24,10 +26,13 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    cffi
     poetry-core
+    setuptools
   ];
 
   propagatedBuildInputs = [
+    cffi
     h3
     numpy
   ];
