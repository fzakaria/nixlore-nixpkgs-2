From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.cornice: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:34 +0000
Message-ID: <257527.patch.01b8102175bc@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/01b8102175bce7f5c5140c12d652a507b6aa8c3c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cornice/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cornice/default.nix b/pkgs/development/python-modules/cornice/default.nix
index 49825c7af2a1..74e96e476588 100644
--- a/pkgs/development/python-modules/cornice/default.nix
+++ b/pkgs/development/python-modules/cornice/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , pyramid
 , simplejson
 , six
@@ -16,7 +17,13 @@ buildPythonPackage rec {
     sha256 = "6edf6f206ff1c3d108d7a7b9ae640a2f4737cfc04f0914ccc4eefe511d3a8985";
   };
 
-  propagatedBuildInputs = [ pyramid simplejson six venusian ];
+  propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
+    pyramid
+    simplejson
+    six
+    venusian
+  ];
 
   # tests not packaged with pypi release
   doCheck = false;
