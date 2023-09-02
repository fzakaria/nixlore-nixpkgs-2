From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.wandb: remove tensorflow from nativeCheckInputs
Date: Sat, 02 Sep 2023 16:54:21 +0000
Message-ID: <252976.patch.e70f097aee00@nixpkgs.nixlore.dev>
In-Reply-To: <252976@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976/commits/e70f097aee00b657ff326a89f5eb67287210e3b5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 25f7e4b98dd91..6e27d9aa6b422 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -48,7 +48,6 @@
 , setuptools
 , shortuuid
 , substituteAll
-, tensorflow
 , torch
 , tqdm
 }:
@@ -128,7 +127,6 @@ buildPythonPackage rec {
     pytestCheckHook
     responses
     scikit-learn
-    tensorflow
     torch
     tqdm
   ];
@@ -255,6 +253,9 @@ buildPythonPackage rec {
     # Requires metaflow which is not packaged as of 2023-04-25.
     "tests/pytest_tests/unit_tests/test_metaflow.py"
 
+    # Requires tensorflow which is broken as of 2023-09-03
+    "tests/pytest_tests/unit_tests/test_keras.py"
+
     # See https://github.com/wandb/wandb/issues/5423
     "tests/pytest_tests/unit_tests/test_docker.py"
     "tests/pytest_tests/unit_tests/test_library_public.py"
