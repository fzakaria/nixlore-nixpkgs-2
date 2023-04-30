From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.django-tables2: add changelog to meta
Date: Sun, 30 Apr 2023 21:47:38 +0000
Message-ID: <229190.patch.e239ffd4073b@nixpkgs.nixlore.dev>
In-Reply-To: <229190@nixpkgs.nixlore.dev>
References: <229190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229190/commits/e239ffd4073b6b67d154b55c657655b8c1487693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add optional-dependencies
---
 .../python-modules/django-tables2/default.nix     | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
index fddbb2449375..d325dd3222f5 100644
--- a/pkgs/development/python-modules/django-tables2/default.nix
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -11,20 +11,26 @@ buildPythonPackage rec {
   pname = "django-tables2";
   version = "2.5.3";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "jieter";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-rM1infxRJEbvhoI4ORbRu3U3RX8VZ65VpinapRIgnQI=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rM1infxRJEbvhoI4ORbRu3U3RX8VZ65VpinapRIgnQI=";
   };
 
   propagatedBuildInputs = [
     django
-    tablib
   ];
 
+  passthru.optional-dependencies = {
+    tablib = [
+      tablib
+    ];
+  };
+
   pythonImportsCheck = [
     # Requested setting DJANGO_TABLES2_TEMPLATE, but settings are not configured.
   ];
@@ -39,6 +45,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Django app for creating HTML tables";
     homepage = "https://github.com/jieter/django-tables2";
+    changelog = "https://github.com/jieter/django-tables2/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = with maintainers; [ hexa ];
   };
