From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] python3Packages.django-taggit: rename from django_taggit and refactor
Date: Wed, 27 Oct 2021 09:52:11 +0000
Message-ID: <143112.patch.0a41e93ce4e5@nixpkgs.nixlore.dev>
In-Reply-To: <143112@nixpkgs.nixlore.dev>
References: <143112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143112/commits/0a41e93ce4e5458c900701e3e8fdbbfca526cc17
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-taggit/default.nix  | 51 +++++++++++++++++++
 .../python-modules/django_taggit/default.nix  | 42 ---------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 53 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-taggit/default.nix
 delete mode 100644 pkgs/development/python-modules/django_taggit/default.nix

diff --git a/pkgs/development/python-modules/django-taggit/default.nix b/pkgs/development/python-modules/django-taggit/default.nix
new file mode 100644
index 000000000000..e410b72437c0
--- /dev/null
+++ b/pkgs/development/python-modules/django-taggit/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, django
+, djangorestframework
+, mock
+, isort
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "django-taggit";
+  version = "1.5.1";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e5bb62891f458d55332e36a32e19c08d20142c43f74bc5656c803f8af25c084a";
+  };
+
+  propagatedBuildInputs = [
+    django
+  ];
+
+  pythonImportsCheck = [
+    "taggit"
+  ];
+
+  checkInputs = [
+    djangorestframework
+  ];
+
+  checkPhase = ''
+    # prove we're running tests against installed package, not build dir
+    rm -r taggit
+    # Replace directory of locale
+    substituteInPlace ./tests/test_utils.py \
+      --replace 'os.path.dirname(__file__), ".."' "\"$out/lib/python${lib.versions.majorMinor python.version}/site-packages/\""
+    ${python.interpreter} -m django test --settings=tests.settings
+  '';
+
+  meta = with lib; {
+    description = "Simple tagging for django";
+    homepage = "https://github.com/jazzband/django-taggit";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ desiderius ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/django_taggit/default.nix b/pkgs/development/python-modules/django_taggit/default.nix
deleted file mode 100644
index 5dcdb67ebae1..000000000000
--- a/pkgs/development/python-modules/django_taggit/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib
-, buildPythonPackage
-, python
-, fetchPypi
-, pythonOlder
-, django
-, djangorestframework
-, mock
-, isort
-, isPy3k
-}:
-
-buildPythonPackage rec {
-  pname = "django-taggit";
-  version = "1.5.1";
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "e5bb62891f458d55332e36a32e19c08d20142c43f74bc5656c803f8af25c084a";
-  };
-
-  propagatedBuildInputs = [ isort django djangorestframework ];
-
-  checkInputs = [ mock ];
-  checkPhase = ''
-    # prove we're running tests against installed package, not build dir
-    rm -r taggit
-    # Replace directory of locale
-    substituteInPlace ./tests/test_utils.py \
-      --replace 'os.path.dirname(__file__), ".."' "\"$out/lib/python${lib.versions.majorMinor python.version}/site-packages/\""
-    ${python.interpreter} -m django test --settings=tests.settings
-  '';
-
-  meta = with lib; {
-    description = "django-taggit is a reusable Django application for simple tagging";
-    homepage = "https://github.com/alex/django-taggit/tree/master/";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ desiderius ];
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5bfce49a82be..a6b9ac968431 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -45,6 +45,7 @@ mapAliases ({
   discogs_client = discogs-client; # added 2021-07-02
   djangorestframework-jwt = drf-jwt; # added 2021-07-20
   django_redis = django-redis; # added 2021-10-11
+  django_taggit = django-taggit; # added 2021-10-11
   dns = dnspython; # added 2017-12-10
   dogpile_cache = dogpile-cache; # added 2021-10-28
   faulthandler = throw "faulthandler is built into ${python.executable}"; # added 2021-07-12
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0fcfd7447d8..83ac6eee3169 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2211,7 +2211,7 @@ in {
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
 
-  django_taggit = callPackage ../development/python-modules/django_taggit { };
+  django-taggit = callPackage ../development/python-modules/django-taggit { };
 
   django_treebeard = callPackage ../development/python-modules/django_treebeard { };
 
