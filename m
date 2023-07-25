From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python310Packages.django-colorful: rename from django_colorful
Date: Tue, 25 Jul 2023 14:07:21 +0000
Message-ID: <245390.patch.3d717e820ca3@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/3d717e820ca31115ba490622d0a1301a5da53cfc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-colorful/default.nix               | 28 +++++++++++++++++++
 .../python-modules/django-raster/default.nix  |  4 +--
 .../django_colorful/default.nix               | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 4 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-colorful/default.nix
 delete mode 100644 pkgs/development/python-modules/django_colorful/default.nix

diff --git a/pkgs/development/python-modules/django-colorful/default.nix b/pkgs/development/python-modules/django-colorful/default.nix
new file mode 100644
index 000000000000..5de127a97221
--- /dev/null
+++ b/pkgs/development/python-modules/django-colorful/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+}:
+
+buildPythonPackage rec {
+  pname = "django-colorful";
+  version = "1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fd246f2fb297ed074dc4349966d33a1c82d0308b7fb0d6ef6e2e76b90cefffb7";
+  };
+
+  # Tests aren't run
+  doCheck = false;
+
+  # Requires Django >= 1.8
+  buildInputs = [ django ];
+
+  meta = with lib; {
+    description = "Django extension that provides database and form color fields";
+    homepage = "https://github.com/charettes/django-colorful";
+    license = licenses.mit;
+  };
+
+}
diff --git a/pkgs/development/python-modules/django-raster/default.nix b/pkgs/development/python-modules/django-raster/default.nix
index f590aca527f4..673a86797266 100644
--- a/pkgs/development/python-modules/django-raster/default.nix
+++ b/pkgs/development/python-modules/django-raster/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, isPy3k,
-  numpy, django_colorful, pillow, psycopg2,
+  numpy, django-colorful, pillow, psycopg2,
   pyparsing, django, celery, boto3, importlib-metadata
 }:
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   # Tests require a postgresql + postgis server
   doCheck = false;
 
-  propagatedBuildInputs = [ numpy django_colorful pillow psycopg2
+  propagatedBuildInputs = [ numpy django-colorful pillow psycopg2
                             pyparsing django celery boto3 importlib-metadata ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/django_colorful/default.nix b/pkgs/development/python-modules/django_colorful/default.nix
deleted file mode 100644
index 5de127a97221..000000000000
--- a/pkgs/development/python-modules/django_colorful/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-}:
-
-buildPythonPackage rec {
-  pname = "django-colorful";
-  version = "1.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "fd246f2fb297ed074dc4349966d33a1c82d0308b7fb0d6ef6e2e76b90cefffb7";
-  };
-
-  # Tests aren't run
-  doCheck = false;
-
-  # Requires Django >= 1.8
-  buildInputs = [ django ];
-
-  meta = with lib; {
-    description = "Django extension that provides database and form color fields";
-    homepage = "https://github.com/charettes/django-colorful";
-    license = licenses.mit;
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8aa2b0d21b7b..8049a56bb070 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,7 @@ mapAliases ({
   django-sampledatahelper = throw "django-sampledatahelper was removed because it is no longer compatible to latest Django version"; # added 2022-07-18
   django_2 = throw "Django 2 has reached it's projected EOL in 2022/04 and has therefore been removed."; # added 2022-03-05
   django_appconf = django-appconf; # added 2022-03-03
+  django_colorful = django-colorful; # added 2023-07-25
   django-discover-runner = throw "django-discover-runner was removed because it is no longer maintained."; # added 2022-11-21
   django_environ = django-environ; # added 2021-12-25
   django_extensions = django-extensions; # added 2022-01-09
