From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.wagtail: disable on unsupported Python releases
Date: Sun, 04 Jun 2023 12:12:00 +0000
Message-ID: <235919.patch.fd9d20bfd5b7@nixpkgs.nixlore.dev>
In-Reply-To: <235919@nixpkgs.nixlore.dev>
References: <235919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235919/commits/fd9d20bfd5b701051d0f03762f010f0752457c56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail/default.nix        | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 54f5a8ce1790..2bbff0485b21 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -1,4 +1,5 @@
-{ anyascii
+{ lib
+, anyascii
 , beautifulsoup4
 , buildPythonPackage
 , callPackage
@@ -12,10 +13,10 @@
 , fetchPypi
 , html5lib
 , l18n
-, lib
 , openpyxl
 , permissionedforms
 , pillow
+, pythonOlder
 , requests
 , telepath
 , willow
@@ -24,10 +25,13 @@
 buildPythonPackage rec {
   pname = "wagtail";
   version = "4.2.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-s89gs3H//Dc3k6BLZUC4APyDgiWY9LetWAkI+kXQTf8=";
+    hash = "sha256-s89gs3H//Dc3k6BLZUC4APyDgiWY9LetWAkI+kXQTf8=";
   };
 
   postPatch = ''
@@ -36,23 +40,23 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    anyascii
+    beautifulsoup4
     django
+    django_treebeard
+    django-filter
     django-modelcluster
     django-taggit
-    django_treebeard
     djangorestframework
-    django-filter
-    pillow
-    beautifulsoup4
+    draftjs-exporter
     html5lib
-    willow
-    requests
+    l18n
     openpyxl
-    anyascii
-    draftjs-exporter
     permissionedforms
+    pillow
+    requests
     telepath
-    l18n
+    willow
   ];
 
   # Tests are in separate derivation because they require a package that depends
