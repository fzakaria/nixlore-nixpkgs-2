From: =?utf-8?q?Danie=CC=88l_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: fix build
Date: Tue, 13 Dec 2022 10:50:43 +0000
Message-ID: <205898.patch.dad3f747532d@nixpkgs.nixlore.dev>
In-Reply-To: <205898@nixpkgs.nixlore.dev>
References: <205898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205898/commits/dad3f747532dfcd982620a6f1f2a802134fbebdf
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logging test of `wandb` failed, because another package
(`PythonGit`) clutters the logs about not being able to confirm
whether we are running in a Cygwin environment. So, simply
disable the test.
---
 pkgs/development/python-modules/wandb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ad1ac6da5dd3..b649bd16880a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -114,6 +114,7 @@ buildPythonPackage rec {
     "tests/unit_tests_old/test_footer.py"
     "tests/unit_tests_old/test_internal_api.py"
     "tests/unit_tests_old/test_keras.py"
+    "tests/unit_tests_old/test_logging.py"
     "tests/unit_tests_old/test_metric_internal.py"
     "tests/unit_tests_old/test_public_api.py"
     "tests/unit_tests_old/test_report_api.py"
