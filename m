From: "Daniel K Lyons" <dlyons@nrao.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastparquet: remove unnecessary numba dependency
Date: Wed, 12 Apr 2023 14:39:55 +0000
Message-ID: <225897.patch.ef54de77dcf1@nixpkgs.nixlore.dev>
In-Reply-To: <225897@nixpkgs.nixlore.dev>
References: <225897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225897/commits/ef54de77dcf14a5551cb4938d875a7429a3663e2
X-GitHub-Login: dklyons81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastparquet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
index 16e3bd7ed229..f0d234390b11 100644
--- a/pkgs/development/python-modules/fastparquet/default.nix
+++ b/pkgs/development/python-modules/fastparquet/default.nix
@@ -5,7 +5,6 @@
 , cython
 , setuptools
 , substituteAll
-, numba
 , numpy
 , pandas
 , cramjam
@@ -14,6 +13,7 @@
 , python-lzo
 , pytestCheckHook
 , pythonOlder
+, packaging
 }:
 
 buildPythonPackage rec {
@@ -53,10 +53,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     cramjam
     fsspec
-    numba
     numpy
     pandas
     thrift
+    packaging
   ];
 
   passthru.optional-dependencies = {
