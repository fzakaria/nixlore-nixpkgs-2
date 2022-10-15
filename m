From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.django-crispy-forms: refactoring
Date: Sat, 15 Oct 2022 20:08:24 +0000
Message-ID: <196189.patch.5ffe661e2f20@nixpkgs.nixlore.dev>
In-Reply-To: <196189@nixpkgs.nixlore.dev>
References: <196189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196189/commits/5ffe661e2f20e401859e523d726523d1ef0a2fa4
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-crispy-forms/default.nix           | 67 ++++++++++++++++---
 1 file changed, 56 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
index 2677d8ec5262..f1902457c5cf 100644
--- a/pkgs/development/python-modules/django-crispy-forms/default.nix
+++ b/pkgs/development/python-modules/django-crispy-forms/default.nix
@@ -1,45 +1,90 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
+, fetchpatch
+# setup.py
 , django
+# requirements/dev.txt
+, pre-commit
+, twine
+, wheel
+# requirements/lint.txt
+, black
+, flake8
+, isort
+# flake8-comprehensions
+# requirements/testing.txt
 , pytestCheckHook
+, pytest-cov
 , pytest-django
 }:
 
-buildPythonPackage rec {
+let django-crispy-forms = buildPythonPackage rec {
   pname = "django-crispy-forms";
   version = "1.14.0";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = "django-crispy-forms";
-    repo = "django-crispy-forms";
+    owner = pname;
+    repo = pname;
     rev = version;
-    sha256 = "sha256-NZ2lWxsQHc7Qc4HDoWgjJTZ/bJHmjpBf3q1LVLtzA+8=";
+    hash = "sha256-NZ2lWxsQHc7Qc4HDoWgjJTZ/bJHmjpBf3q1LVLtzA+8=";
   };
 
+
+  patches = [
+    # RuntimeError: Model class source.crispy_forms.tests.forms.CrispyTestModel doesn't declare an explicit app_label and isn't in an application in INSTALLED_APPS.
+    # https://github.com/django-crispy-forms/django-crispy-forms/issues/803
+    (fetchpatch {
+      name = "fix-tests-add-app-label.patch";
+      url = "https://github.com/yuuyins/django-crispy-forms/commit/0c358081c2c53170badd7374181c9f277f7a7e2b.patch";
+      hash = "sha256-x6ag8MU3GDy9rYpuYO9OgeVnkqjGKwqZRGEN8uOIbQQ=";
+    })
+  ];
+
   propagatedBuildInputs = [
     django
+    pre-commit
+    twine
+    wheel
   ];
 
-  # FIXME: RuntimeError: Model class source.crispy_forms.tests.forms.CrispyTestModel doesn't declare an explicit app_label and isn't in an application in INSTALLED_APPS.
-  doCheck = false;
-
   checkInputs = [
+    # black
+    # flake8
+    # isort
+    # pytest-cov
+
     pytest-django
     pytestCheckHook
   ];
 
   pytestFlagsArray = [
+  # ds stands for django settings https://pytest-django.readthedocs.io/en/latest/configuring_django.html
     "--ds=crispy_forms.tests.test_settings"
     "crispy_forms/tests/"
   ];
 
-  pythonImportsCheck = [ "crispy_forms" ];
+  pythonImportsCheck = [
+    "crispy_forms"
+  ];
+
+  doCheck = false;
+
+  # FIXME
+  # RuntimeError: Conflicting 'crispytestmodel' models in application 'crispy': <class 'crispy_forms.tests.forms.CrispyTestModel'> and <class 'source.crispy_forms.tests.forms.CrispyTestModel
+  # https://github.com/django-crispy-forms/django-crispy-forms/issues/803#issuecomment-1279806968
+  passthru.tests = {
+    default = django-crispy-forms.overridePythonAttrs (oldAttrs: {
+      doCheck = true;
+    });
+  };
 
   meta = with lib; {
-    description = "The best way to have DRY Django forms.";
+    description = "Strict separation of config from code";
     homepage = "https://django-crispy-forms.readthedocs.io/en/latest/";
     license = licenses.mit;
-    maintainers = with maintainers; [ ambroisie ];
+    maintainers = with maintainers; [ ambroisite ];
   };
-}
+}; in django-crispy-forms
