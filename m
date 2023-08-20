From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.distrax: 0.1.3 -> 0.1.4
Date: Sun, 20 Aug 2023 13:26:19 +0000
Message-ID: <250349.patch.b8b687fc6de2@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349/commits/b8b687fc6de211719719d5e233ca97319c1cff5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distrax/default.nix         | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index 80dc392c603d..71145c3fdb28 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -1,12 +1,18 @@
 { lib
-, fetchPypi
 , buildPythonPackage
+, fetchPypi
+, absl-py
+, chex
+, jax
+, jaxlib
 , numpy
 , tensorflow-probability
-, chex
 , dm-haiku
+, mock
+, optax
 , pytestCheckHook
-, jaxlib
+, tensorflow
+, tensorflow-datasets
 }:
 
 buildPythonPackage rec {
@@ -19,7 +25,9 @@ buildPythonPackage rec {
   };
 
   buildInputs = [
+    absl-py
     chex
+    jax
     jaxlib
     numpy
     tensorflow-probability
@@ -27,7 +35,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dm-haiku
+    mock
+    optax
     pytestCheckHook
+    tensorflow
+    tensorflow-datasets
   ];
 
   pythonImportsCheck = [
