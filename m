From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: fix package testing
Date: Mon, 10 Jul 2023 03:02:44 +0000
Message-ID: <242575.patch.b406d7e742ce@nixpkgs.nixlore.dev>
In-Reply-To: <242575@nixpkgs.nixlore.dev>
References: <242575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242575/commits/b406d7e742ce124bd3921fcff7bd1299bd8a1411
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/posthog/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 25f1d90a8611..d6136cf71723 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 # build inputs
@@ -9,12 +8,9 @@
 , backoff
 , python-dateutil
 # check inputs
+, pytestCheckHook
 , mock
 , freezegun
-, pylint
-, flake8
-, coverage
-, pytest
 }:
 let
   pname = "posthog";
@@ -40,18 +36,22 @@ buildPythonPackage {
   ];
 
   nativeCheckInputs = [
+    pytestCheckHook
     mock
     freezegun
-    pylint
-    flake8
-    coverage
-    pytest
   ];
 
   pythonImportsCheck = [
     "posthog"
   ];
 
+  disabledTests = [
+    "test_load_feature_flags_wrong_key"
+    # Tests require network access
+    "test_request"
+    "test_upload"
+  ];
+
   meta = with lib; {
     description = "Official PostHog python library";
     homepage = "https://github.com/PostHog/posthog-python";
