From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wandb: relax protobuf version
Date: Tue, 04 Oct 2022 06:32:24 +0000
Message-ID: <194351.patch.38a42b4623dc@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351/commits/38a42b4623dc08363cf46276b318162be18ff4fb
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index a466c9919f43..5a8ab0823c20 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -25,6 +25,7 @@
 , pytestCheckHook
 , python-dateutil
 , pythonOlder
+, pythonRelaxDepsHook
 , torch
 , pyyaml
 , requests
@@ -58,6 +59,10 @@ buildPythonPackage rec {
     })
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   # setuptools is necessary since pkg_resources is required at runtime.
   propagatedBuildInputs = [
     click
@@ -99,6 +104,8 @@ buildPythonPackage rec {
     tqdm
   ];
 
+  pythonRelaxDeps = [ "protobuf" ];
+
   disabledTestPaths = [
     # Tests that try to get chatty over sockets or spin up servers, not possible in the nix build environment.
     "tests/unit_tests/integrations/test_keras.py"
