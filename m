From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-reversion: rename from django_reversion
Date: Sat, 18 Jun 2022 13:03:47 +0000
Message-ID: <178146.patch.cb47db3e5934@nixpkgs.nixlore.dev>
In-Reply-To: <178146@nixpkgs.nixlore.dev>
References: <178146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178146/commits/cb47db3e59341f53247555885caee5f5bfa0b5fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-reversion/default.nix              | 29 +++++++++++++++++++
 .../django_reversion/default.nix              | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-reversion/default.nix
 delete mode 100644 pkgs/development/python-modules/django_reversion/default.nix

diff --git a/pkgs/development/python-modules/django-reversion/default.nix b/pkgs/development/python-modules/django-reversion/default.nix
new file mode 100644
index 000000000000..a4f93c6ce2da
--- /dev/null
+++ b/pkgs/development/python-modules/django-reversion/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+}:
+
+buildPythonPackage rec {
+  pname = "django-reversion";
+  version = "5.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-orJqS4SxEzgTbKnWRXpK8wcJkseoliOzSQCaEj8o6h0=";
+  };
+
+  # tests assume the availability of a mysql/postgresql database
+  doCheck = false;
+
+  propagatedBuildInputs = [ django ];
+
+  pythonImportsCheck = [ "reversion" ];
+
+  meta = with lib; {
+    description = "An extension to the Django web framework that provides comprehensive version control facilities";
+    homepage = "https://github.com/etianen/django-reversion";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/django_reversion/default.nix b/pkgs/development/python-modules/django_reversion/default.nix
deleted file mode 100644
index a4f93c6ce2da..000000000000
--- a/pkgs/development/python-modules/django_reversion/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-}:
-
-buildPythonPackage rec {
-  pname = "django-reversion";
-  version = "5.0.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-orJqS4SxEzgTbKnWRXpK8wcJkseoliOzSQCaEj8o6h0=";
-  };
-
-  # tests assume the availability of a mysql/postgresql database
-  doCheck = false;
-
-  propagatedBuildInputs = [ django ];
-
-  pythonImportsCheck = [ "reversion" ];
-
-  meta = with lib; {
-    description = "An extension to the Django web framework that provides comprehensive version control facilities";
-    homepage = "https://github.com/etianen/django-reversion";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c84d0739d31f..488b8c4785ef 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -61,6 +61,7 @@ mapAliases ({
   django_extensions = django-extensions; # added 2022-01-09
   django_guardian = django-guardian; # added 2022-05-19
   django_modelcluster = django-modelcluster; # added 2022-04-02
+  django_reversion = django-reversion; # added 2022-06-18
   django_polymorphic = django-polymorphic; # added 2022-05-24
   django_redis = django-redis; # added 2021-10-11
   django_taggit = django-taggit; # added 2021-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b35084c4be..a7f147dca090 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2440,7 +2440,7 @@ in {
 
   djangorestframework-simplejwt = callPackage ../development/python-modules/djangorestframework-simplejwt { };
 
-  django_reversion = callPackage ../development/python-modules/django_reversion { };
+  django-reversion = callPackage ../development/python-modules/django-reversion { };
 
   django-sampledatahelper = callPackage ../development/python-modules/django-sampledatahelper { };
 
