From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-compressor: rename from django_compressor
Date: Mon, 01 Aug 2022 10:14:16 +0000
Message-ID: <184545.patch.33ee10c80ec3@nixpkgs.nixlore.dev>
In-Reply-To: <184545@nixpkgs.nixlore.dev>
References: <184545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184545/commits/33ee10c80ec35dabd5296678472f93f216d3ac18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seahub/default.nix             |  2 +-
 .../django-compressor/default.nix             | 29 +++++++++++++++++++
 .../django-mailman3/default.nix               |  4 +--
 .../django_compressor/default.nix             | 29 -------------------
 pkgs/servers/mail/mailman/hyperkitty.nix      |  2 +-
 .../servers/web-apps/healthchecks/default.nix |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-compressor/default.nix
 delete mode 100644 pkgs/development/python-modules/django_compressor/default.nix

diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
index 235b3026a6d2..bf236e179ccd 100644
--- a/pkgs/applications/networking/seahub/default.nix
+++ b/pkgs/applications/networking/seahub/default.nix
@@ -40,6 +40,7 @@ python.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python.pkgs; [
     django
     future
+    django-compressor
     django-statici18n
     django-webpack-loader
     django-simple-captcha
@@ -48,7 +49,6 @@ python.pkgs.buildPythonApplication rec {
     mysqlclient
     pillow
     python-dateutil
-    django_compressor
     djangorestframework
     openpyxl
     requests
diff --git a/pkgs/development/python-modules/django-compressor/default.nix b/pkgs/development/python-modules/django-compressor/default.nix
new file mode 100644
index 000000000000..f07461f1bdd8
--- /dev/null
+++ b/pkgs/development/python-modules/django-compressor/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildPythonPackage, fetchPypi,
+  rcssmin, rjsmin, django-appconf }:
+
+buildPythonPackage rec {
+    pname = "django-compressor";
+    version = "4.0";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-HbkbbQQpNjami9Eyjce7kNY2sClfZ7HMbU+hArn9JfY=";
+    };
+    postPatch = ''
+      substituteInPlace setup.py \
+        --replace 'rcssmin == 1.0.6' 'rcssmin' \
+        --replace 'rjsmin == 1.1.0' 'rjsmin'
+    '';
+
+    # requires django-sekizai, which we don't have packaged yet
+    doCheck = false;
+
+    propagatedBuildInputs = [ rcssmin rjsmin django-appconf ];
+
+    meta = with lib; {
+      description = "Compresses linked and inline JavaScript or CSS into single cached files";
+      homepage = "https://django-compressor.readthedocs.org/en/latest/";
+      license = licenses.mit;
+      maintainers = with maintainers; [ desiderius ];
+    };
+}
diff --git a/pkgs/development/python-modules/django-mailman3/default.nix b/pkgs/development/python-modules/django-mailman3/default.nix
index cc04bf0d441f..9486764e2783 100644
--- a/pkgs/development/python-modules/django-mailman3/default.nix
+++ b/pkgs/development/python-modules/django-mailman3/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, django-gravatar2, django_compressor
+{ lib, buildPythonPackage, fetchPypi, django-gravatar2, django-compressor
 , django-allauth, mailmanclient, django, mock
 }:
 
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    django-gravatar2 django_compressor django-allauth mailmanclient
+    django-gravatar2 django-compressor django-allauth mailmanclient
   ];
   checkInputs = [ django mock ];
 
diff --git a/pkgs/development/python-modules/django_compressor/default.nix b/pkgs/development/python-modules/django_compressor/default.nix
deleted file mode 100644
index f71582418449..000000000000
--- a/pkgs/development/python-modules/django_compressor/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi,
-  rcssmin, rjsmin, django-appconf }:
-
-buildPythonPackage rec {
-    pname = "django_compressor";
-    version = "4.0";
-
-    src = fetchPypi {
-      inherit pname version;
-      sha256 = "sha256-HbkbbQQpNjami9Eyjce7kNY2sClfZ7HMbU+hArn9JfY=";
-    };
-    postPatch = ''
-      substituteInPlace setup.py \
-        --replace 'rcssmin == 1.0.6' 'rcssmin' \
-        --replace 'rjsmin == 1.1.0' 'rjsmin'
-    '';
-
-    # requires django-sekizai, which we don't have packaged yet
-    doCheck = false;
-
-    propagatedBuildInputs = [ rcssmin rjsmin django-appconf ];
-
-    meta = with lib; {
-      description = "Compresses linked and inline JavaScript or CSS into single cached files";
-      homepage = "https://django-compressor.readthedocs.org/en/latest/";
-      license = licenses.mit;
-      maintainers = with maintainers; [ desiderius ];
-    };
-}
diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index 2b8959a8f37b..406e104e881c 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     django-haystack
     django-mailman3
     django-q
-    django_compressor
+    django-compressor
     django-extensions
     djangorestframework
     flufl_lock
diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
index aef269907ac1..2f0f3740ca55 100644
--- a/pkgs/servers/web-apps/healthchecks/default.nix
+++ b/pkgs/servers/web-apps/healthchecks/default.nix
@@ -38,7 +38,7 @@ py.pkgs.buildPythonApplication rec {
     cronsim
     cryptography
     django
-    django_compressor
+    django-compressor
     fido2
     minio
     psycopg2
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5122f35a058e..29dda4426854 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2378,7 +2378,7 @@ in {
 
   django_compat = callPackage ../development/python-modules/django-compat { };
 
-  django_compressor = callPackage ../development/python-modules/django_compressor { };
+  django-compressor = callPackage ../development/python-modules/django-compressor { };
 
   django-configurations = callPackage ../development/python-modules/django-configurations { };
 
