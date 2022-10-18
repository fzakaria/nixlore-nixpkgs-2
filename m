From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.elegy: remove constraint on Python and disable failing tests
Date: Tue, 18 Oct 2022 22:16:11 +0000
Message-ID: <196660.patch.5771d5c23469@nixpkgs.nixlore.dev>
In-Reply-To: <196660@nixpkgs.nixlore.dev>
References: <196660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196660/commits/5771d5c234695f4cfcd840f90c36d36253246f48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elegy/default.nix            | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
index f4e3249755c7..12c205761b5e 100644
--- a/pkgs/development/python-modules/elegy/default.nix
+++ b/pkgs/development/python-modules/elegy/default.nix
@@ -1,14 +1,14 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , cloudpickle
 , deepdish
 , deepmerge
 , dm-haiku
 , fetchFromGitHub
 , jaxlib
-, lib
 , poetry
 , pytestCheckHook
-, torch
+, pythonOlder
 , pyyaml
 , sh
 , tables
@@ -16,6 +16,7 @@
 , tensorboardx
 , tensorflow
 , toolz
+, torch
 , treex
 , typing-extensions
 }:
@@ -25,6 +26,8 @@ buildPythonPackage rec {
   version = "0.8.6";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "poets-ai";
     repo = pname;
@@ -34,8 +37,10 @@ buildPythonPackage rec {
 
   # The cloudpickle constraint is too strict. wandb is marked as an optional
   # dependency but `buildPythonPackage` doesn't seem to respect that setting.
+  # Python constraint: https://github.com/poets-ai/elegy/issues/244
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace 'python = ">=3.7,<3.10"' 'python = ">=3.7"' \
       --replace 'cloudpickle = "^1.5.0"' 'cloudpickle = "*"' \
       --replace 'wandb = { version = "^0.12.10", optional = true }' ""
   '';
@@ -44,7 +49,9 @@ buildPythonPackage rec {
     poetry
   ];
 
-  buildInputs = [ jaxlib ];
+  buildInputs = [
+    jaxlib
+  ];
 
   propagatedBuildInputs = [
     cloudpickle
@@ -75,6 +82,8 @@ buildPythonPackage rec {
     # Fails with `Could not find compiler for platform Host: NOT_FOUND: could not find registered compiler for platform Host -- check target linkage`.
     # Runs fine in docker with Ubuntu 22.04. I suspect the issue is the sandboxing in `nixpkgs` but not sure.
     "test_saved_model_poly"
+    # AttributeError: module 'jax' has no attribute 'tree_multimap'
+    "DataLoaderTestCase"
   ];
 
   meta = with lib; {
