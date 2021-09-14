From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.pyroma: backport upstream python-3.7 test fix
Date: Tue, 14 Sep 2021 21:04:15 +0000
Message-ID: <137895.patch.6b4002f4be8f@nixpkgs.nixlore.dev>
In-Reply-To: <137895@nixpkgs.nixlore.dev>
References: <137895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137895/commits/6b4002f4be8fe2e645101705d9da06af02da29d3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: https://github.com/NixOS/nixpkgs/issues/136901
---
 pkgs/development/python-modules/pyroma/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pyroma/default.nix b/pkgs/development/python-modules/pyroma/default.nix
index 9d2c220c472f..a1d8457294b3 100644
--- a/pkgs/development/python-modules/pyroma/default.nix
+++ b/pkgs/development/python-modules/pyroma/default.nix
@@ -1,8 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , docutils
 , python
+, pythonOlder
 , pygments
 , setuptools
 , requests
@@ -19,6 +21,17 @@ buildPythonPackage rec {
     sha256 = "0ln9w984n48nyxwzd1y48l6b18lnv52radcyizaw56lapcgxrzdr";
   };
 
+  patches = lib.optionals (pythonOlder "3.8") [
+    # upstream fix for python-3.7 test failures:
+    #  https://github.com/NixOS/nixpkgs/issues/136901
+    (fetchpatch {
+      name = "fix-py37-tests.patch";
+      url = "https://github.com/regebro/pyroma/commit/d30bc41da7d17a0737eb8ad2267457eff4cac82c.patch";
+      sha256 = "003vvp360cc05kas6bm6pdd6wgw4x3399sprr6pl7f654s730psq";
+      excludes = [ "HISTORY.txt" ];
+    })
+  ];
+
   propagatedBuildInputs = [
     docutils
     pygments
