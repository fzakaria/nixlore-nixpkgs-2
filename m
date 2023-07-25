From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python310Packages.django-modelcluster: normalize dirname
Date: Tue, 25 Jul 2023 14:07:30 +0000
Message-ID: <245390.patch.b558fa791a9e@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/b558fa791a9eb05509321c1c3479ba7e153e319a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-modelcluster/default.nix           | 49 +++++++++++++++++++
 .../django_modelcluster/default.nix           | 49 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-modelcluster/default.nix
 delete mode 100644 pkgs/development/python-modules/django_modelcluster/default.nix

diff --git a/pkgs/development/python-modules/django-modelcluster/default.nix b/pkgs/development/python-modules/django-modelcluster/default.nix
new file mode 100644
index 000000000000..b7fbc9f2b179
--- /dev/null
+++ b/pkgs/development/python-modules/django-modelcluster/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, django
+, django-taggit
+, pytz
+, pythonOlder
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "django-modelcluster";
+  version = "6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "wagtail";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-p6hvOkPWRVJYLHvwyn9nS05wblikRFmlSYZuLiCcuqc=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    pytz
+  ];
+
+  passthru.optional-dependencies.taggit = [
+    django-taggit
+  ];
+
+  nativeCheckInputs = passthru.optional-dependencies.taggit;
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} ./runtests.py --noinput
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Django extension to allow working with 'clusters' of models as a single unit, independently of the database";
+    homepage = "https://github.com/torchbox/django-modelcluster/";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ desiderius ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/django_modelcluster/default.nix b/pkgs/development/python-modules/django_modelcluster/default.nix
deleted file mode 100644
index b7fbc9f2b179..000000000000
--- a/pkgs/development/python-modules/django_modelcluster/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, django
-, django-taggit
-, pytz
-, pythonOlder
-, python
-}:
-
-buildPythonPackage rec {
-  pname = "django-modelcluster";
-  version = "6.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.5";
-
-  src = fetchFromGitHub {
-    owner = "wagtail";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-p6hvOkPWRVJYLHvwyn9nS05wblikRFmlSYZuLiCcuqc=";
-  };
-
-  propagatedBuildInputs = [
-    django
-    pytz
-  ];
-
-  passthru.optional-dependencies.taggit = [
-    django-taggit
-  ];
-
-  nativeCheckInputs = passthru.optional-dependencies.taggit;
-
-  checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} ./runtests.py --noinput
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Django extension to allow working with 'clusters' of models as a single unit, independently of the database";
-    homepage = "https://github.com/torchbox/django-modelcluster/";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ desiderius ];
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb6181631a99..7106cd66f807 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2861,7 +2861,7 @@ self: super: with self; {
 
   django-model-utils = callPackage ../development/python-modules/django-model-utils { };
 
-  django-modelcluster = callPackage ../development/python-modules/django_modelcluster { };
+  django-modelcluster = callPackage ../development/python-modules/django-modelcluster { };
 
   django-multiselectfield = callPackage ../development/python-modules/django-multiselectfield { };
 
