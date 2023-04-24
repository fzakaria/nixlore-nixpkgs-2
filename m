From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.djangorestframework-guardian2: init at 0.5.0
Date: Mon, 24 Apr 2023 20:20:39 +0000
Message-ID: <228011.patch.98ddb7deb1ff@nixpkgs.nixlore.dev>
In-Reply-To: <228011@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011/commits/98ddb7deb1ff53048d3bde83e48f5109b6c1045f
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-guardian2/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/djangorestframework-guardian2/default.nix

diff --git a/pkgs/development/python-modules/djangorestframework-guardian2/default.nix b/pkgs/development/python-modules/djangorestframework-guardian2/default.nix
new file mode 100644
index 000000000000..786a401d80b6
--- /dev/null
+++ b/pkgs/development/python-modules/djangorestframework-guardian2/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, django-guardian
+, djangorestframework
+}:
+
+buildPythonPackage rec {
+  pname = "djangorestframework-guardian2";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "johnthagen";
+    repo = "django-rest-framework-guardian2";
+    rev = "v${version}";
+    hash = "sha256-aW20xEmVTAgwayWMJsabmyKNW65NftJyQANtT6JV74U=";
+  };
+
+  postPatch = ''
+    chmod +x manage.py
+    patchShebangs manage.py
+  '';
+
+  propagatedBuildInputs = [
+    django-guardian
+    djangorestframework
+  ];
+
+  checkPhase = ''
+    ./manage.py test
+  '';
+
+  pythonImportsCheck = [ "rest_framework_guardian" ];
+
+  meta = with lib; {
+    description = "Django-guardian support for Django REST Framework";
+    homepage = "https://github.com/johnthagen/django-rest-framework-guardian2/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d124af9813b..da210e54f751 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2745,6 +2745,8 @@ self: super: with self; {
 
   djangorestframework-guardian = callPackage ../development/python-modules/djangorestframework-guardian { };
 
+  djangorestframework-guardian2 = callPackage ../development/python-modules/djangorestframework-guardian2 { };
+
   djangorestframework-recursive = callPackage ../development/python-modules/djangorestframework-recursive { };
 
   djangorestframework-simplejwt = callPackage ../development/python-modules/djangorestframework-simplejwt { };
