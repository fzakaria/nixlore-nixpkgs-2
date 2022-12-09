From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.numpy: use untested cython
Date: Fri, 09 Dec 2022 18:43:17 +0000
Message-ID: <205350.patch.25a8b94f1332@nixpkgs.nixlore.dev>
In-Reply-To: <205350@nixpkgs.nixlore.dev>
References: <205350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205350/commits/25a8b94f13322811ffb6bee3209b65d3d7377964
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to avoid infinite recursion.
---
 pkgs/development/python-modules/numpy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 6f13a90e2ec3..92b011fdac36 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -57,7 +57,10 @@ in buildPythonPackage rec {
     ./numpy-distutils-C++.patch
   ];
 
-  nativeBuildInputs = [ gfortran cython ];
+  nativeBuildInputs = [
+    gfortran
+    (cython.overridePythonAttrs (_: { doCheck = false; }))
+  ];
   buildInputs = [ blas lapack ];
 
   # we default openblas to build with 64 threads
