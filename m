From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.celery: skip hydra-failing tests on darwin
Date: Mon, 30 May 2022 23:46:19 +0000
Message-ID: <175542.patch.a27f49a4493c@nixpkgs.nixlore.dev>
In-Reply-To: <175542@nixpkgs.nixlore.dev>
References: <175542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175542/commits/a27f49a4493c551aa7f4a3e31ec0bc3b865c4089
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these tests cause darwin hydra to hit open file limits

(cherry picked from commit 71c7efa3877218ea3cd6ed07f95e804dd10d7daf)
---
 pkgs/development/python-modules/celery/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index bae04c73f347..95825187b07b 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -74,6 +74,11 @@ buildPythonPackage rec {
   disabledTests = [
     "msgpack"
     "test_check_privileges_no_fchown"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # too many open files on hydra
+    "test_cleanup"
+    "test_with_autoscaler_file_descriptor_safety"
+    "test_with_file_descriptor_safety"
   ];
 
   pythonImportsCheck = [
