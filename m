From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python310Packages.django-vite: add changelog to meta
Date: Fri, 23 Dec 2022 14:01:34 +0000
Message-ID: <207420.patch.38334be6a955@nixpkgs.nixlore.dev>
In-Reply-To: <207420@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420/commits/38334be6a955bc9d8908543b608d43257d48e89e
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-vite/default.nix    | 25 ++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-vite/default.nix b/pkgs/development/python-modules/django-vite/default.nix
index 551eaf640d6e..9a8a7c5e4617 100644
--- a/pkgs/development/python-modules/django-vite/default.nix
+++ b/pkgs/development/python-modules/django-vite/default.nix
@@ -1,26 +1,39 @@
-{ lib, fetchFromGitHub, buildPythonPackage, django }:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, django
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "django-vite";
   version = "2.0.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "MrBin99";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-lYRFNHTIQBn7CDnWFxSzXELzqEtQcbwHedSZnR7ZtbE=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-lYRFNHTIQBn7CDnWFxSzXELzqEtQcbwHedSZnR7ZtbE=";
   };
 
-  propagatedBuildInputs = [ django ];
+  propagatedBuildInputs = [
+    django
+  ];
 
   # Package doesn’t have any tests
   doCheck = false;
 
-  pythonImportsCheck = [ "django_vite" ];
+  pythonImportsCheck = [
+    "django_vite"
+  ];
 
   meta = with lib; {
-    description = " Integration of ViteJS in a Django project.";
+    description = "Integration of ViteJS in a Django project";
     homepage = "https://github.com/MrBin99/django-vite";
+    changelog = "https://github.com/MrBin99/django-vite/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ sephi ];
   };
