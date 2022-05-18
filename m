From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.django-guardian: normalise attr, add pythonImportsCheck, adopt
Date: Wed, 18 May 2022 23:54:47 +0000
Message-ID: <173552.patch.1568b6c5fd84@nixpkgs.nixlore.dev>
In-Reply-To: <173552@nixpkgs.nixlore.dev>
References: <173552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173552/commits/1568b6c5fd8491e76d71deb316e094ed20cf5225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-guardian/default.nix               | 37 +++++++++++++++++++
 .../django_guardian/default.nix               | 22 -----------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 39 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-guardian/default.nix
 delete mode 100644 pkgs/development/python-modules/django_guardian/default.nix

diff --git a/pkgs/development/python-modules/django-guardian/default.nix b/pkgs/development/python-modules/django-guardian/default.nix
new file mode 100644
index 000000000000..6dd9c669a3f1
--- /dev/null
+++ b/pkgs/development/python-modules/django-guardian/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django-environ
+, mock
+, django
+, pytestCheckHook
+, pytest-django
+}:
+
+buildPythonPackage rec {
+  pname = "django-guardian";
+  version = "2.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c58a68ae76922d33e6bdc0e69af1892097838de56e93e78a8361090bcd9f89a0";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  checkInputs = [
+    django-environ
+    mock
+    pytestCheckHook
+    pytest-django
+  ];
+
+  pythonImportsCheck = [ "guardian" ];
+
+  meta = with lib; {
+    description = "Per object permissions for Django";
+    homepage = "https://github.com/django-guardian/django-guardian";
+    license = with licenses; [ mit bsd2 ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/django_guardian/default.nix b/pkgs/development/python-modules/django_guardian/default.nix
deleted file mode 100644
index c7bda13dd9ab..000000000000
--- a/pkgs/development/python-modules/django_guardian/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi
-, django-environ, mock, django
-, pytest, pytest-runner, pytest-django
-}:
-buildPythonPackage rec {
-  pname = "django-guardian";
-  version = "2.4.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c58a68ae76922d33e6bdc0e69af1892097838de56e93e78a8361090bcd9f89a0";
-  };
-
-  checkInputs = [ pytest pytest-runner pytest-django django-environ mock ];
-  propagatedBuildInputs = [ django ];
-
-  meta = with lib; {
-    description = "Per object permissions for Django";
-    homepage = "https://github.com/django-guardian/django-guardian";
-    license = [ licenses.mit licenses.bsd2 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d76d079eab29..29827b54712c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -57,6 +57,7 @@ mapAliases ({
   django_appconf = django-appconf; # added 2022-03-03
   django_environ = django-environ; # added 2021-12-25
   django_extensions = django-extensions; # added 2022-01-09
+  django_guardian = django-guardian; # added 2022-05-19
   django_modelcluster = django-modelcluster; # added 2022-04-02
   django_redis = django-redis; # added 2021-10-11
   django_taggit = django-taggit; # added 2021-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e25e0968fa7d..cc55c40e2645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2321,7 +2321,7 @@ in {
 
   django-gravatar2 = callPackage ../development/python-modules/django-gravatar2 { };
 
-  django_guardian = callPackage ../development/python-modules/django_guardian { };
+  django-guardian = callPackage ../development/python-modules/django-guardian { };
 
   django-haystack = callPackage ../development/python-modules/django-haystack { };
 
