From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python310Packages.django-classy-tags: rename from django_classytags
Date: Tue, 25 Jul 2023 14:07:28 +0000
Message-ID: <245390.patch.80391145e9bf@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/80391145e9bf09c541ee8c2b91b49d5d0e1c429b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-classy-tags/default.nix            | 38 +++++++++++++++++++
 .../python-modules/django-sekizai/default.nix |  4 +-
 .../django_classytags/default.nix             | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-classy-tags/default.nix
 delete mode 100644 pkgs/development/python-modules/django_classytags/default.nix

diff --git a/pkgs/development/python-modules/django-classy-tags/default.nix b/pkgs/development/python-modules/django-classy-tags/default.nix
new file mode 100644
index 000000000000..06a336be0814
--- /dev/null
+++ b/pkgs/development/python-modules/django-classy-tags/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "django-classy-tags";
+  version = "4.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-25/Hxe0I3CYZzEwZsZUUzawT3bYYJ4qwcJTGJtKO7w0=";
+  };
+
+  propagatedBuildInputs = [
+    django
+  ];
+
+  # pypi version doesn't include runtest.py, needed to run tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "classytags"
+  ];
+
+  meta = with lib; {
+    description = "Class based template tags for Django";
+    homepage = "https://github.com/divio/django-classy-tags";
+    changelog = "https://github.com/django-cms/django-classy-tags/blob/${version}/CHANGELOG.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-sekizai/default.nix b/pkgs/development/python-modules/django-sekizai/default.nix
index 3c4e351f25b4..0c28ee283a1d 100644
--- a/pkgs/development/python-modules/django-sekizai/default.nix
+++ b/pkgs/development/python-modules/django-sekizai/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchPypi
 , buildPythonPackage
-, django_classytags
+, django-classy-tags
 , pytestCheckHook
 , pytest-django
 }:
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    django_classytags
+    django-classy-tags
   ];
 
   checkInputs = [
diff --git a/pkgs/development/python-modules/django_classytags/default.nix b/pkgs/development/python-modules/django_classytags/default.nix
deleted file mode 100644
index 06a336be0814..000000000000
--- a/pkgs/development/python-modules/django_classytags/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "django-classy-tags";
-  version = "4.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-25/Hxe0I3CYZzEwZsZUUzawT3bYYJ4qwcJTGJtKO7w0=";
-  };
-
-  propagatedBuildInputs = [
-    django
-  ];
-
-  # pypi version doesn't include runtest.py, needed to run tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "classytags"
-  ];
-
-  meta = with lib; {
-    description = "Class based template tags for Django";
-    homepage = "https://github.com/divio/django-classy-tags";
-    changelog = "https://github.com/django-cms/django-classy-tags/blob/${version}/CHANGELOG.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ffa27249c9a6..f20d8a2d6b5d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,7 @@ mapAliases ({
   django-sampledatahelper = throw "django-sampledatahelper was removed because it is no longer compatible to latest Django version"; # added 2022-07-18
   django_2 = throw "Django 2 has reached it's projected EOL in 2022/04 and has therefore been removed."; # added 2022-03-05
   django_appconf = django-appconf; # added 2022-03-03
+  django_classytags = django-classy-tags; # added 2023-07-25
   django_colorful = django-colorful; # added 2023-07-25
   django_compat = django-compat; # added 2023-07-25
   django_contrib_comments = django-contrib-comments; # added 2023-07-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f23211c6c242..a42d32ae81b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2771,7 +2771,7 @@ self: super: with self; {
 
   django-ckeditor = callPackage ../development/python-modules/django-ckeditor { };
 
-  django_classytags = callPackage ../development/python-modules/django_classytags { };
+  django-classy-tags = callPackage ../development/python-modules/django-classy-tags { };
 
   django-cleanup = callPackage ../development/python-modules/django-cleanup { };
 
