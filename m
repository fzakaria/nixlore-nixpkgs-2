From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.jax: 0.4.5 -> 0.4.11
Date: Tue, 13 Jun 2023 22:43:38 +0000
Message-ID: <237648.patch.c5d37a1b58ea@nixpkgs.nixlore.dev>
In-Reply-To: <237648@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648/commits/c5d37a1b58ea38068400a68dd67e37f3b4ed2732
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 4901467262f3..ee46ebeb0b82 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -8,6 +8,7 @@
 , jaxlib-bin
 , lapack
 , matplotlib
+, ml-dtypes
 , numpy
 , opt-einsum
 , pytestCheckHook
@@ -27,7 +28,7 @@ let
 in
 buildPythonPackage rec {
   pname = "jax";
-  version = "0.4.5";
+  version = "0.4.11";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -37,7 +38,7 @@ buildPythonPackage rec {
     repo = pname;
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     rev = "refs/tags/${pname}-v${version}";
-    hash = "sha256-UJzX8zP3qaEUIV5hPJhiGiLJO7k8p962MHWxIHDY1ZA=";
+    hash = "sha256-plGZ62Kq4faWj8crTPT7n3Ope0bEEfw0nzPEWkI5VDo=";
   };
 
   # jaxlib is _not_ included in propagatedBuildInputs because there are
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     absl-py
     etils
+    ml-dtypes
     numpy
     opt-einsum
     scipy
