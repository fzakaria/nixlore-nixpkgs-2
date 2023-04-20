From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.asyncsleepiq: 1.2.3 -> 1.3.2
Date: Thu, 20 Apr 2023 02:53:44 +0000
Message-ID: <227188.patch.233b1e5a7342@nixpkgs.nixlore.dev>
In-Reply-To: <227188@nixpkgs.nixlore.dev>
References: <227188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227188/commits/233b1e5a7342123547f60d96211dbbc492f5ecc2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kbickar/asyncsleepiq/releases/tag/v1.3.2
---
 pkgs/development/python-modules/asyncsleepiq/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncsleepiq/default.nix b/pkgs/development/python-modules/asyncsleepiq/default.nix
index 1266019371b7..dc689bd53aa3 100644
--- a/pkgs/development/python-modules/asyncsleepiq/default.nix
+++ b/pkgs/development/python-modules/asyncsleepiq/default.nix
@@ -7,20 +7,24 @@
 
 buildPythonPackage rec {
   pname = "asyncsleepiq";
-  version = "1.2.3";
+  version = "1.3.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X+bJyzQxWJaS1/KNOE/3zQKSbwUpm9XN35HYf6s+BPs=";
+    hash = "sha256-zV+R78+6z5q3byv+bAZsqN6NL3OulTqS3EjgQ56IC+Q=";
   };
 
   propagatedBuildInputs = [
     aiohttp
   ];
 
+  pythonNamespaces = [
+    "asyncsleepiq"
+  ];
+
   # upstream has no tests
   doCheck = false;
 
