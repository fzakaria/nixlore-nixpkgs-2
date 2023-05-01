From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-import-export: 3.1.0 -> 3.2.0
Date: Mon, 01 May 2023 12:41:45 +0000
Message-ID: <229278.patch.040cf878bf09@nixpkgs.nixlore.dev>
In-Reply-To: <229278@nixpkgs.nixlore.dev>
References: <229278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229278/commits/040cf878bf099bb7790f600c269bde1566b50d5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/django-import-export/django-import-export/blob/3.2.0/docs/changelog.rst
---
 .../python-modules/django-import-export/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index 0858c8b320fe..bc87f6f5dfd6 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -4,6 +4,7 @@
 , diff-match-patch
 , django
 , fetchFromGitHub
+, psycopg2
 , python
 , pythonOlder
 , pytz
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "django-import-export";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-GvauDAkQd8dVCgon8nC7FPW4yLM7kS72g8bOBwt9RuY=";
+    hash = "sha256-ws9gUPCr5nM8HGbCt9+6IFjLgAKiCMQRkY/yfIb2mng=";
   };
 
   propagatedBuildInputs = [
@@ -32,6 +33,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     chardet
+    psycopg2
     pytz
   ];
 
