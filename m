From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shtab: fix tests
Date: Mon, 24 Jan 2022 08:32:12 +0000
Message-ID: <156458.patch.4bc413a25d07@nixpkgs.nixlore.dev>
In-Reply-To: <156458@nixpkgs.nixlore.dev>
References: <156458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156458/commits/4bc413a25d070dd1b9e9221ac6940361b27b6d06
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index efac8148a72a..78e160058b23 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -5,6 +5,7 @@
 , pytestCheckHook
 , pythonOlder
 , setuptools-scm
+, bashInteractive
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,7 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    bashInteractive
     pytest-timeout
     pytestCheckHook
   ];
@@ -37,11 +39,6 @@ buildPythonPackage rec {
       --replace " --cov=shtab --cov-report=term-missing --cov-report=xml" ""
   '';
 
-  disabledTests = [
-    # bash tests are failing
-    "bash"
-  ];
-
   pythonImportsCheck = [
     "shtab"
   ];
