From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-polymorphic: 2.1.2 -> 3.1, adopt, normalise attr
Date: Wed, 18 May 2022 23:42:33 +0000
Message-ID: <173549.patch.0997b7fc2997@nixpkgs.nixlore.dev>
In-Reply-To: <173549@nixpkgs.nixlore.dev>
References: <173549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173549/commits/0997b7fc2997ba913604f2df6f11c054212c4452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-polymorphic/default.nix | 15 +++++++++------
 pkgs/top-level/python-aliases.nix                 |  1 +
 pkgs/top-level/python-packages.nix                |  2 +-
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-polymorphic/default.nix b/pkgs/development/python-modules/django-polymorphic/default.nix
index 4b8d79a2917e..daebb7f7e048 100644
--- a/pkgs/development/python-modules/django-polymorphic/default.nix
+++ b/pkgs/development/python-modules/django-polymorphic/default.nix
@@ -2,26 +2,29 @@
 
 buildPythonPackage rec {
   pname = "django-polymorphic";
-  version = "2.1.2";
+  version = "3.1";
 
-  # PyPI tarball is missing some test files
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "django-polymorphic";
+    repo = "django-polymorphic";
     rev = "v${version}";
-    sha256 = "0zghrq7y7g2ls38cz6y98qj5xwnn992slhb95qyp6l66d420j179";
+    sha256 = "sha256-JJY+FoMPSnWuSsNIas2JedGJpdm6RfPE3E1VIjGuXIc=";
   };
 
-  checkInputs = [ dj-database-url ];
   propagatedBuildInputs = [ django ];
 
+  checkInputs = [ dj-database-url ];
+
   checkPhase = ''
     ${python.interpreter} runtests.py
   '';
 
+  pythonImportsCheck = [ "polymorphic" ];
+
   meta = with lib; {
     homepage = "https://github.com/django-polymorphic/django-polymorphic";
     description = "Improved Django model inheritance with automatic downcasting";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
 }
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d76d079eab29..a85217bd9ee4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -58,6 +58,7 @@ mapAliases ({
   django_environ = django-environ; # added 2021-12-25
   django_extensions = django-extensions; # added 2022-01-09
   django_modelcluster = django-modelcluster; # added 2022-04-02
+  django_polymorphic = django-polymorphic; # added 2022-05-24
   django_redis = django-redis; # added 2021-10-11
   django_taggit = django-taggit; # added 2021-10-11
   dns = dnspython; # added 2017-12-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e25e0968fa7d..0591c95a973d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2358,7 +2358,7 @@ in {
 
   django-picklefield = callPackage ../development/python-modules/django-picklefield { };
 
-  django_polymorphic = callPackage ../development/python-modules/django-polymorphic { };
+  django-polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
   django-postgresql-netfields = callPackage ../development/python-modules/django-postgresql-netfields { };
 
