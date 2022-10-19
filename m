From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.django-celery-beat: disable on older Python releases
Date: Wed, 19 Oct 2022 16:25:24 +0000
Message-ID: <196782.patch.5e679251a950@nixpkgs.nixlore.dev>
In-Reply-To: <196782@nixpkgs.nixlore.dev>
References: <196782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196782/commits/5e679251a950e101d67a7c6495dee84c49180fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-celery-beat/default.nix   | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
index 6e2fd1925a24..b933a1f89cec 100644
--- a/pkgs/development/python-modules/django-celery-beat/default.nix
+++ b/pkgs/development/python-modules/django-celery-beat/default.nix
@@ -9,15 +9,20 @@
 , pytest-timeout
 , pytest-django
 , case
-, pytestCheckHook }:
+, pytestCheckHook
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "django-celery-beat";
   version = "2.4.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-WO/pRg5Dc6JBwrPYOVGPKaKK4ZvICo26INogTH6lBhM=";
+    hash = "sha256-WO/pRg5Dc6JBwrPYOVGPKaKK4ZvICo26INogTH6lBhM=";
   };
 
   propagatedBuildInputs = [
@@ -40,7 +45,9 @@ buildPythonPackage rec {
     "t/unit/test_schedulers.py"
   ];
 
-  pythonImportsCheck = [ "django_celery_beat" ];
+  pythonImportsCheck = [
+    "django_celery_beat"
+  ];
 
   meta = with lib; {
     description = "Celery Periodic Tasks backed by the Django ORM";
