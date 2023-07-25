From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python310Packages.django-contrib-comments: rename from django_contrib_comments
Date: Tue, 25 Jul 2023 14:07:23 +0000
Message-ID: <245390.patch.dff9f186603f@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/dff9f186603f762422e94e83796eef2c3bf72bcf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-contrib-comments/default.nix       | 24 +++++++++++++++++++
 .../django_contrib_comments/default.nix       | 24 -------------------
 .../python-modules/mezzanine/default.nix      |  4 ++--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 28 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-contrib-comments/default.nix
 delete mode 100644 pkgs/development/python-modules/django_contrib_comments/default.nix

diff --git a/pkgs/development/python-modules/django-contrib-comments/default.nix b/pkgs/development/python-modules/django-contrib-comments/default.nix
new file mode 100644
index 000000000000..66189a88d0d6
--- /dev/null
+++ b/pkgs/development/python-modules/django-contrib-comments/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+}:
+
+buildPythonPackage rec {
+  pname = "django-contrib-comments";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SN4A8VZ34BaiFq7/IF1uAOQ5HJpXAhNsZBGcRytzVto=";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  meta = with lib; {
+    homepage = "https://github.com/django/django-contrib-comments";
+    description = "The code formerly known as django.contrib.comments";
+    license = licenses.bsd0;
+  };
+
+}
diff --git a/pkgs/development/python-modules/django_contrib_comments/default.nix b/pkgs/development/python-modules/django_contrib_comments/default.nix
deleted file mode 100644
index 66189a88d0d6..000000000000
--- a/pkgs/development/python-modules/django_contrib_comments/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-}:
-
-buildPythonPackage rec {
-  pname = "django-contrib-comments";
-  version = "2.2.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SN4A8VZ34BaiFq7/IF1uAOQ5HJpXAhNsZBGcRytzVto=";
-  };
-
-  propagatedBuildInputs = [ django ];
-
-  meta = with lib; {
-    homepage = "https://github.com/django/django-contrib-comments";
-    description = "The code formerly known as django.contrib.comments";
-    license = licenses.bsd0;
-  };
-
-}
diff --git a/pkgs/development/python-modules/mezzanine/default.nix b/pkgs/development/python-modules/mezzanine/default.nix
index d9e537b057df..9eda32b4e48a 100644
--- a/pkgs/development/python-modules/mezzanine/default.nix
+++ b/pkgs/development/python-modules/mezzanine/default.nix
@@ -4,7 +4,7 @@
 , buildPythonPackage
 , chardet
 , django
-, django_contrib_comments
+, django-contrib-comments
 , fetchPypi
 , filebrowser_safe
 , future
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     bleach
     chardet
     django
-    django_contrib_comments
+    django-contrib-comments
     filebrowser_safe
     future
     grappelli_safe
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1b73370fdd45..690ccdda851e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -87,6 +87,7 @@ mapAliases ({
   django_appconf = django-appconf; # added 2022-03-03
   django_colorful = django-colorful; # added 2023-07-25
   django_compat = django-compat; # added 2023-07-25
+  django_contrib_comments = django-contrib-comments; # added 2023-07-25
   django-discover-runner = throw "django-discover-runner was removed because it is no longer maintained."; # added 2022-11-21
   django_environ = django-environ; # added 2021-12-25
   django_extensions = django-extensions; # added 2022-01-09
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2560d10e476b..418206563242 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2787,7 +2787,7 @@ self: super: with self; {
 
   django-context-decorator = callPackage ../development/python-modules/django-context-decorator { };
 
-  django_contrib_comments = callPackage ../development/python-modules/django_contrib_comments { };
+  django-contrib-comments = callPackage ../development/python-modules/django-contrib-comments { };
 
   django-cors-headers = callPackage ../development/python-modules/django-cors-headers { };
 
