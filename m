From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python311Packages.rich: 13.3.1 -> 13.3.5
Date: Wed, 10 May 2023 07:14:16 +0000
Message-ID: <231026.patch.08b4149d34f7@nixpkgs.nixlore.dev>
In-Reply-To: <231026@nixpkgs.nixlore.dev>
References: <231026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231026/commits/08b4149d34f7b1bbcef63f79904de9eac1d5ee9f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Textualize/rich/compare/refs/tags/v13.3.1...v13.3.5

Changelog: https://github.com/Textualize/rich/blob/v13.3.5/CHANGELOG.md
---
 pkgs/development/python-modules/rich/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index d334ce183951..24a25e2756a5 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -7,6 +7,7 @@
 , pygments
 , typing-extensions
 , pytestCheckHook
+, setuptools
 
 # for passthru.tests
 , enrich
@@ -17,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "rich";
-  version = "13.3.1";
+  version = "13.3.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -26,14 +27,17 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-1soeb3aD4wB4stILvfOga/YZtyH6jd0XvnxkLmbW4G0=";
+    hash = "sha256-PnyO5u0gxfYKT6xr0k3H0lbLl9wKPl6oxR1mM9A0Hys=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    poetry-core
+  ];
 
   propagatedBuildInputs = [
     markdown-it-py
     pygments
+    setuptools
   ] ++ lib.optionals (pythonOlder "3.9") [
     typing-extensions
   ];
