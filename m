From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pyproj: 3.4.1 -> 3.5.0
Date: Tue, 28 Mar 2023 20:15:54 +0000
Message-ID: <223627.patch.f00ebf3ab7ba@nixpkgs.nixlore.dev>
In-Reply-To: <223627@nixpkgs.nixlore.dev>
References: <223627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223627/commits/f00ebf3ab7bad3fcf91dc185eebc1c85ad726656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyproj4/pyproj/compare/refs/tags/3.4.1...3.5.0

Changelog: https://github.com/pyproj4/pyproj/blob/refs/tags/3.5.0/docs/history.rst
---
 .../python-modules/pyproj/default.nix         | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 3d781098dbed..3ad88bc54937 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , python
 , proj
 , pythonOlder
@@ -18,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pyproj";
-  version = "3.4.1";
+  version = "3.5.0";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "pyproj4";
     repo = "pyproj";
     rev = "refs/tags/${version}";
-    hash = "sha256-SbuamcVXvbV5eGm08jhbp1yBno60vkniHrH5xrPej2A=";
+    hash = "sha256-Vsje8gEJWNt2P1WOFm/IZSpJo04N0CXWxcmfADmP/M4=";
   };
 
   # force pyproj to use ${proj}
@@ -35,23 +34,6 @@ buildPythonPackage rec {
       proj = proj;
       projdev = proj.dev;
     })
-    # update tests for PROJ 9.2
-    (fetchpatch {
-      url = "https://github.com/pyproj4/pyproj/commit/59d16f57387bbd09b4d61ab95ac520cfec103af1.patch";
-      hash = "sha256-pSDkb+c02KNNlGPwBN/9TQdVJorLr2xvvFB92h84OsQ=";
-    })
-    (fetchpatch {
-      url = "https://github.com/pyproj4/pyproj/commit/dd06b3fee4eaafe80da3414560107ecdda42f5e0.patch";
-      hash = "sha256-6CFVdtovfGqWGXq4auX2DtY7sT4Y0amTJ7phjq5emYM=";
-    })
-    (fetchpatch {
-      url = "https://github.com/pyproj4/pyproj/commit/9283f962e4792da2a7f05ba3735c1ed7f3479502.patch";
-      hash = "sha256-GVYXOAQBHL5WkAF7OczHyGxo7vq8LmT7I/R1jUPCxi4=";
-    })
-    (fetchpatch {
-      url = "https://github.com/pyproj4/pyproj/commit/9dfbb2465296cc8f0de2ff1d68a9b65f7cef52e1.patch";
-      hash = "sha256-F+qS9JZF0JjqyapFhEhIcZ/WHJyfI3jiMC8K7uTpWUA=";
-    })
   ];
 
   nativeBuildInputs = [ cython ];
