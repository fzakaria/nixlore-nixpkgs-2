From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.sqlalchemy: 1.4.45 -> 1.4.46"
Date: Mon, 23 Jan 2023 23:22:36 +0000
Message-ID: <212329.patch.083d71d42bdd@nixpkgs.nixlore.dev>
In-Reply-To: <212329@nixpkgs.nixlore.dev>
References: <212329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212329/commits/083d71d42bddf7420b2776342630569cda532600
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 915fd5f93cd3ffbf0eb3f629b3dd2edfed56f5c2.

This fixes the buildbot package from the following error:

    error: builder for '/nix/store/i7chps5jxa0q2ymzjbkgh1rgdzdhzfzq-python3.10-buildbot-3.7.0.drv' failed with exit code 1;
    last 25 log lines:
    > ===============================================================================
    > [SKIPPED]
    > Need to install hvac to test VaultAuthenticatorToken
    >
    > buildbot.test.unit.test_secret_in_hvac.TestSecretInVaultAuthenticatorToken.test_authenticate
    > ===============================================================================
    > [SKIPPED]
    > unidiff is required for GitDiffInfo tests
    >
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_complex_diff
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_diff_failure
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_empty_diff
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_merge_base_failure
    > ===============================================================================
    > [ERROR]
    > Traceback (most recent call last):
    >   File "/nix/store/2m4mif9lkr2afl829asqq7mi94q0d73z-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/trial/_synctest.py", line 1068, in run
    >     warnings.warn_explicit(**w)
    > sqlalchemy.exc.RemovedIn20Warning: Deprecated API features detected! These feature(s) are not compatible with SQLAlchemy 2.0. To prevent incompatible upgrades prior to updating applications, ensure requirements files are pinned to "sqlalchemy<2.0". Set environment variable SQLALCHEMY_WARN_20=1 to show all deprecation warnings.  Set environment variable SQLALCHEMY_SILENCE_UBER_WARNING=1 to silence this message. (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9) (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9)
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index f378437b4723..39e4e55390bc 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -39,12 +39,12 @@
 
 buildPythonPackage rec {
   pname = "SQLAlchemy";
-  version = "1.4.46";
+  version = "1.4.45"; # TODO: check python3Packages.fastapi when updating to >= 1.4.42
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aRO4JH2KKS74MVFipRkx4rQM6RaB8bbxj2lwRSAMSjA=";
+    hash = "sha256-/WmFCGAJOj9p/v4KtW0EHt/f4YUQtT2aLq7LovFfp5U=";
   };
 
   nativeBuildInputs = lib.optionals (!isPyPy) [
