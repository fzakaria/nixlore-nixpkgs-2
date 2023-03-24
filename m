From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-ckeditor: init at 6.5.1
Date: Fri, 24 Mar 2023 15:12:46 +0000
Message-ID: <222905.patch.f4233482a963@nixpkgs.nixlore.dev>
In-Reply-To: <222905@nixpkgs.nixlore.dev>
References: <222905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222905/commits/f4233482a9639ef78aea36c1dcd8dc9363e10c77
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-ckeditor/default.nix               | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ckeditor/default.nix

diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
new file mode 100644
index 000000000000..93710f606d1e
--- /dev/null
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, django
+, django-js-asset
+, fetchFromGitHub
+, python
+, setuptools-scm
+, django-extensions
+, selenium
+, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "django-ckeditor";
+  version = "6.5.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "django-ckeditor";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-Gk8mAG0WIMQZolaE1sRDmzSkfiNHi/BWiotEtIC4WLk=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    django
+    django-js-asset
+    pillow
+  ];
+
+  DJANGO_SETTINGS_MODULE = "ckeditor_demo.settings";
+
+  checkInputs = [
+    django-extensions
+    selenium
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m django test
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "ckeditor"
+  ];
+
+  meta = with lib; {
+    description = " Django admin CKEditor integration";
+    homepage = "https://github.com/django-ckeditor/django-ckeditor";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f24f353537b6..c0bf77bb0a59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2578,6 +2578,8 @@ self: super: with self; {
 
   django-celery-results = callPackage ../development/python-modules/django-celery-results { };
 
+  django-ckeditor = callPackage ../development/python-modules/django-ckeditor { };
+
   django_classytags = callPackage ../development/python-modules/django_classytags { };
 
   django-cleanup = callPackage ../development/python-modules/django-cleanup { };
