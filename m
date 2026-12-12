From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zstandard: 0.25.0 -> 0.26.0
Date: Sat, 12 Dec 2026 19:16:23 +0000
Message-ID: <601487.patch.693dcb5e4d2d@nixpkgs.nixlore.dev>
In-Reply-To: <601487@nixpkgs.nixlore.dev>
References: <601487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601487/commits/693dcb5e4d2d83d29afe9133b6895827a5089c59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/indygreg/python-zstandard/compare/0.25.0...0.26.0

Changelog: https://github.com/indygreg/python-zstandard/releases/tag/0.26.0
---
 .../python-modules/zstandard/default.nix      | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 52103894859c..97faba09656f 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -1,35 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   isPyPy,
   cffi,
+  packaging,
   setuptools,
   hypothesis,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zstandard";
-  version = "0.25.0";
+  version = "0.26.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-dxPhF50WLPXHkG2oduwsy5w6ncvf/vDMf3DDZnogXws=";
+  src = fetchFromGitHub {
+    owner = "indygreg";
+    repo = "python-zstandard";
+    tag = finalAttrs.version;
+    hash = "sha256-5Iswxb0k2i7Yx9GEk7Z312/CDJK/G8ZxZz/DCeLSFkI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "cffi~=" "cffi>="
-  '';
-
   build-system = [
-    cffi
+    packaging
     setuptools
+  ]
+  ++ lib.optionals (!isPyPy) [
+    cffi
   ];
 
-  dependencies = lib.optionals isPyPy [ cffi ];
+  optional-dependencies = {
+    cffi = lib.optionals (!isPyPy) [ cffi ];
+  };
 
   # python-zstandard depends on unstable zstd C APIs and may break with version mismatches,
   # so we don't provide system zstd for this package
@@ -47,9 +50,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "zstandard" ];
 
   meta = {
+    changelog = "https://github.com/indygreg/python-zstandard/releases/tag/${finalAttrs.src.tag}";
     description = "Zstandard bindings for Python";
     homepage = "https://github.com/indygreg/python-zstandard";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
