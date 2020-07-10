From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django_3_0: init at 3.0.8
Date: Fri, 10 Jul 2020 13:54:48 +0000
Message-ID: <92848.patch.326b61f5f44e@nixpkgs.nixlore.dev>
In-Reply-To: <92848@nixpkgs.nixlore.dev>
References: <92848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92848/commits/326b61f5f44e0555ea9fe380ca9bc48822f1bab4
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django/3.0-gis-libs.template.patch        | 24 ++++++++++++
 .../development/python-modules/django/3_0.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/django/3.0-gis-libs.template.patch
 create mode 100644 pkgs/development/python-modules/django/3_0.nix

diff --git a/pkgs/development/python-modules/django/3.0-gis-libs.template.patch b/pkgs/development/python-modules/django/3.0-gis-libs.template.patch
new file mode 100644
index 000000000000..95fb30cce3da
--- /dev/null
+++ b/pkgs/development/python-modules/django/3.0-gis-libs.template.patch
@@ -0,0 +1,24 @@
+diff -Nur a/django/contrib/gis/gdal/libgdal.py b/django/contrib/gis/gdal/libgdal.py
+--- a/django/contrib/gis/gdal/libgdal.py	2020-07-09 22:34:05.330568948 +0100
++++ b/django/contrib/gis/gdal/libgdal.py	2020-07-09 22:35:08.679095615 +0100
+@@ -14,7 +14,7 @@
+     from django.conf import settings
+     lib_path = settings.GDAL_LIBRARY_PATH
+ except (AttributeError, ImportError, ImproperlyConfigured, OSError):
+-    lib_path = None
++    lib_path = "@gdal@/lib/libgdal@extension@"
+ 
+ if lib_path:
+     lib_names = None
+diff -Nur a/django/contrib/gis/geos/libgeos.py b/django/contrib/gis/geos/libgeos.py
+--- a/django/contrib/gis/geos/libgeos.py	2020-07-09 22:34:05.331568941 +0100
++++ b/django/contrib/gis/geos/libgeos.py	2020-07-09 22:36:24.863526276 +0100
+@@ -24,7 +24,7 @@
+         from django.conf import settings
+         lib_path = settings.GEOS_LIBRARY_PATH
+     except (AttributeError, ImportError, ImproperlyConfigured, OSError):
+-        lib_path = None
++        lib_path = "@geos@/lib/libgeos_c@extension@"
+ 
+     # Setting the appropriate names for the GEOS-C library.
+     if lib_path:
diff --git a/pkgs/development/python-modules/django/3_0.nix b/pkgs/development/python-modules/django/3_0.nix
new file mode 100644
index 000000000000..60ab560cc2ee
--- /dev/null
+++ b/pkgs/development/python-modules/django/3_0.nix
@@ -0,0 +1,39 @@
+{ stdenv, buildPythonPackage, fetchPypi, substituteAll,
+  pythonOlder,
+  geos, gdal, pytz, sqlparse,
+  asgiref,
+  withGdal ? false
+}:
+
+buildPythonPackage rec {
+  pname = "Django";
+  version = "3.0.8";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10jm41nlssisny0dwgmi8hnak8020gqb5h4f52gcjwgwlnzgp99i";
+  };
+
+  patches = stdenv.lib.optional withGdal
+    (substituteAll {
+      src = ./3.0-gis-libs.template.patch;
+      geos = geos;
+      gdal = gdal;
+      extension = stdenv.hostPlatform.extensions.sharedLibrary;
+    })
+  ;
+
+  propagatedBuildInputs = [ pytz sqlparse asgiref ];
+
+  # too complicated to setup
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A high-level Python Web framework";
+    homepage = "https://www.djangoproject.com/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ lsix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4340f6a30ee7..6c46f5d65823 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3607,6 +3607,8 @@ in {
 
   django_2_2 = callPackage ../development/python-modules/django/2_2.nix { };
 
+  django_3_0 = callPackage ../development/python-modules/django/3_0.nix { };
+
   django-allauth = callPackage ../development/python-modules/django-allauth { };
 
   django-anymail = callPackage ../development/python-modules/django-anymail {};
