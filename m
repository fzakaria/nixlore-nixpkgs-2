From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-elasticsearch-dsl: init at 7.2.2
Date: Tue, 20 Sep 2022 03:24:36 +0000
Message-ID: <192000.patch.8d7afb33e603@nixpkgs.nixlore.dev>
In-Reply-To: <192000@nixpkgs.nixlore.dev>
References: <192000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192000/commits/8d7afb33e603a3db1c278c75b66b78f12583e1ac
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-elasticsearch-dsl/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-elasticsearch-dsl/default.nix

diff --git a/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix b/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix
new file mode 100644
index 000000000000..6fe9702ce6e4
--- /dev/null
+++ b/pkgs/development/python-modules/django-elasticsearch-dsl/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchurl
+, django
+, setuptools-scm
+, elasticsearch-dsl
+, twine
+, sphinx
+, coverage
+, mock
+, flake8
+, tox
+, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "django-elasticsearch-dsl";
+  version = "7.2.2";
+
+  src = fetchurl {
+    url = "https://github.com/django-es/django-elasticsearch-dsl/archive/refs/tags/${version}.tar.gz";
+    sha256 = "sha256-/aZchTj4EM+QH42yQrPleo4cKu185DvYB2T/9k9M5/s=";
+  };
+
+  buildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ django elasticsearch-dsl twine sphinx ];
+
+  # django.core.exceptions.ImproperlyConfigured: Requested settings, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
+  doCheck = false;
+
+  checkInputs = [
+    django
+    mock
+    coverage
+    flake8
+    tox
+    pillow
+  ];
+
+  meta = with lib; {
+    description = "A thin wrapper around elasticsearch-dsl-py that allows indexing of django models in elasticsearch.";
+    homepage = "https://github.com/django-es/django-elasticsearch-dsl";
+    license = licenses.asl20;
+    maintainers = with maintainers; [];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 435080f826d3..e6bda754f28e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2524,6 +2524,8 @@ in {
 
   django-encrypted-model-fields = callPackage ../development/python-modules/django-encrypted-model-fields { };
 
+  django-elasticsearch-dsl = callPackage ../development/python-modules/django-elasticsearch-dsl { };
+
   django-environ = callPackage ../development/python-modules/django_environ { };
 
   django-extensions = callPackage ../development/python-modules/django-extensions { };
