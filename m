From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python310Packages.django-silk: rename from django_silk
Date: Tue, 25 Jul 2023 14:07:25 +0000
Message-ID: <245390.patch.aa11efcfb681@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/aa11efcfb681a453001ef6242941d2db0e2c4665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-silk/default.nix    | 100 ++++++++++++++++++
 .../python-modules/django_silk/default.nix    | 100 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 4 files changed, 102 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-silk/default.nix
 delete mode 100644 pkgs/development/python-modules/django_silk/default.nix

diff --git a/pkgs/development/python-modules/django-silk/default.nix b/pkgs/development/python-modules/django-silk/default.nix
new file mode 100644
index 000000000000..0b420e9362c9
--- /dev/null
+++ b/pkgs/development/python-modules/django-silk/default.nix
@@ -0,0 +1,100 @@
+{ lib
+, autopep8
+, buildPythonPackage
+, django
+, factory_boy
+, fetchFromGitHub
+, fetchpatch
+, freezegun
+, gprof2dot
+, jinja2
+, mock
+, networkx
+, pillow
+, pydot
+, pygments
+, python
+, python-dateutil
+, pythonOlder
+, pytz
+, requests
+, setuptools-scm
+, simplejson
+, sqlparse
+}:
+
+buildPythonPackage rec {
+  pname = "django-silk";
+  version = "5.0.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-silk";
+    rev = "refs/tags/${version}";
+    hash = "sha256-91FcOqAYZK7/RCKgXjbQEPUQ2cZRFi7NzVLQF+MMDRI=";
+  };
+
+  # "test_time_taken" tests aren't suitable for reproducible execution, but Django's
+  # test runner doesn't have an easy way to ignore tests - so instead prevent it from picking
+  # them up as tests
+  postPatch = ''
+    substituteInPlace project/tests/test_silky_profiler.py \
+      --replace "def test_time_taken" "def _test_time_taken"
+    substituteInPlace setup.py \
+      --replace 'use_scm_version=True' 'version="${version}"'
+  '';
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    mock
+  ];
+
+  propagatedBuildInputs = [
+    autopep8
+    django
+    gprof2dot
+    jinja2
+    pillow
+    pygments
+    python-dateutil
+    pytz
+    requests
+    simplejson
+    sqlparse
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    networkx
+    pydot
+    factory_boy
+  ];
+
+  pythonImportsCheck = [
+    "silk"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd project
+    DB_ENGINE=sqlite3 DB_NAME=':memory:' ${python.interpreter} manage.py test
+    popd # project
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Silky smooth profiling for the Django Framework";
+    homepage = "https://github.com/jazzband/django-silk";
+    changelog = "https://github.com/jazzband/django-silk/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ris ];
+  };
+}
diff --git a/pkgs/development/python-modules/django_silk/default.nix b/pkgs/development/python-modules/django_silk/default.nix
deleted file mode 100644
index 0b420e9362c9..000000000000
--- a/pkgs/development/python-modules/django_silk/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ lib
-, autopep8
-, buildPythonPackage
-, django
-, factory_boy
-, fetchFromGitHub
-, fetchpatch
-, freezegun
-, gprof2dot
-, jinja2
-, mock
-, networkx
-, pillow
-, pydot
-, pygments
-, python
-, python-dateutil
-, pythonOlder
-, pytz
-, requests
-, setuptools-scm
-, simplejson
-, sqlparse
-}:
-
-buildPythonPackage rec {
-  pname = "django-silk";
-  version = "5.0.3";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "jazzband";
-    repo = "django-silk";
-    rev = "refs/tags/${version}";
-    hash = "sha256-91FcOqAYZK7/RCKgXjbQEPUQ2cZRFi7NzVLQF+MMDRI=";
-  };
-
-  # "test_time_taken" tests aren't suitable for reproducible execution, but Django's
-  # test runner doesn't have an easy way to ignore tests - so instead prevent it from picking
-  # them up as tests
-  postPatch = ''
-    substituteInPlace project/tests/test_silky_profiler.py \
-      --replace "def test_time_taken" "def _test_time_taken"
-    substituteInPlace setup.py \
-      --replace 'use_scm_version=True' 'version="${version}"'
-  '';
-
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
-
-  buildInputs = [
-    mock
-  ];
-
-  propagatedBuildInputs = [
-    autopep8
-    django
-    gprof2dot
-    jinja2
-    pillow
-    pygments
-    python-dateutil
-    pytz
-    requests
-    simplejson
-    sqlparse
-  ];
-
-  nativeCheckInputs = [
-    freezegun
-    networkx
-    pydot
-    factory_boy
-  ];
-
-  pythonImportsCheck = [
-    "silk"
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    pushd project
-    DB_ENGINE=sqlite3 DB_NAME=':memory:' ${python.interpreter} manage.py test
-    popd # project
-
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Silky smooth profiling for the Django Framework";
-    homepage = "https://github.com/jazzband/django-silk";
-    changelog = "https://github.com/jazzband/django-silk/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ris ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1f2ff05094f3..81a910be228f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -100,6 +100,7 @@ mapAliases ({
   django_reversion = django-reversion; # added 2022-06-18
   django_polymorphic = django-polymorphic; # added 2022-05-24
   django_redis = django-redis; # added 2021-10-11
+  django_silk = django-silk; # added 2023-07-25
   django_taggit = django-taggit; # added 2021-10-11
   dns = dnspython; # added 2017-12-10
   dogpile_cache = dogpile-cache; # added 2021-10-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76d8a9388bd8..7f0d4bd76be6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2943,7 +2943,7 @@ self: super: with self; {
 
   django-sesame = callPackage ../development/python-modules/django-sesame { };
 
-  django_silk = callPackage ../development/python-modules/django_silk { };
+  django-silk = callPackage ../development/python-modules/django-silk { };
 
   django-simple-captcha = callPackage ../development/python-modules/django-simple-captcha { };
 
