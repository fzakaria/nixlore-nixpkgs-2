From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.bsuite: Enable more tests
Date: Sun, 17 Jul 2022 09:37:18 +0000
Message-ID: <181827.patch.7515542c3ab5@nixpkgs.nixlore.dev>
In-Reply-To: <181827@nixpkgs.nixlore.dev>
References: <181827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181827/commits/7515542c3ab5fcad7e218b2494d8975152b12a8b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bsuite/default.nix         | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index c577e6142f44..08576e4e6244 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -20,9 +20,11 @@
 , trfl
 , optax
 , pytestCheckHook
-, dm-sonnet }:
+, dm-sonnet
+, rlax
+, distrax }:
 
-buildPythonPackage rec {
+let bsuite = buildPythonPackage rec {
   pname = "bsuite";
   version = "0.3.5";
 
@@ -49,10 +51,12 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    distrax
     dm-haiku
     dm-sonnet
     optax
     pytestCheckHook
+    rlax
     tensorflow-probability
     trfl
   ];
@@ -61,15 +65,6 @@ buildPythonPackage rec {
     "bsuite"
   ];
 
-  disabledTestPaths = [
-    # Disabled because tests require module rlax but this results in infinite
-    # recursion error
-    "bsuite/baselines/jax/actor_critic/run_test.py"
-    "bsuite/baselines/jax/actor_critic_rnn/run_test.py"
-    "bsuite/baselines/jax/boot_dqn/run_test.py"
-    "bsuite/baselines/jax/dqn/run_test.py"
-  ];
-
   disabledTests = [
     # Tests require network connection
     "test_run9"
@@ -89,6 +84,13 @@ buildPythonPackage rec {
     "test_episode_truncation"
   ];
 
+  # escape infinite recursion with rlax
+  doCheck = false;
+
+  passthru.tests = {
+    check = bsuite.overridePythonAttrs (_: { doCheck = true; });
+  };
+
   meta = with lib; {
     description = ''
       Core RL Behaviour Suite. A collection of reinforcement learning
@@ -98,4 +100,4 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
   };
-}
+}; in bsuite
