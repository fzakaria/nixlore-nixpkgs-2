From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/46] python3.pkgs.django-twilio: init at 0.14.3.1
Date: Sat, 15 Jul 2023 22:19:01 +0000
Message-ID: <243735.patch.0813a1e1ed0f@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/0813a1e1ed0f0ba89066c55466a4ad801827c5df
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-dynamic-fixture/default.nix        | 59 +++++++++++++++++
 .../python-modules/django-twilio/default.nix  | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-dynamic-fixture/default.nix
 create mode 100644 pkgs/development/python-modules/django-twilio/default.nix

diff --git a/pkgs/development/python-modules/django-dynamic-fixture/default.nix b/pkgs/development/python-modules/django-dynamic-fixture/default.nix
new file mode 100644
index 000000000000..992f06f79829
--- /dev/null
+++ b/pkgs/development/python-modules/django-dynamic-fixture/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, django
+#, django-json-field
+, gdal
+, django_nose
+, django-polymorphic
+, fetchFromGitHub
+, geopy
+, nose
+, psycopg2
+#, nose_progressive
+, pytest-django
+, pytestCheckHook
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "django-dynamic-fixture";
+  version = "3.1.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "paulocheque";
+    repo = "django-dynamic-fixture";
+    rev = "refs/tags/${version}";
+    hash = "sha256-TyLOP4A5A/yoPunzWKYgREyXvfxJWcSPY43Ec8T41Tg=";
+  };
+
+  propagatedBuildInputs = [
+    django_nose
+    nose
+#    nose_progressive
+    psycopg2
+    django-polymorphic
+    django
+    gdal
+    geopy
+#    django-json-field
+    six
+  ];
+
+  nativeCheckInputs = [
+    gdal
+    pytestCheckHook
+    pytest-django
+  ];
+
+  #env.DJANGO_SETTINGS = "tests.settings";
+
+
+  meta = with lib; {
+    description = "Django Dynamic Fixture (DDF) is a complete and simple library to create dynamic model instances for testing purposes";
+    changelog = "https://github.com/paulocheque/django-dynamic-fixture/blob/${version}";
+    homepage = "https://github.com/paulocheque/django-dynamic-fixture";
+    license = licenses.mit;
+    maintainers = with maintainers; [ der_dennisop ];
+  };
+}
diff --git a/pkgs/development/python-modules/django-twilio/default.nix b/pkgs/development/python-modules/django-twilio/default.nix
new file mode 100644
index 000000000000..bfe1a915f3f0
--- /dev/null
+++ b/pkgs/development/python-modules/django-twilio/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, django
+, django-dynamic-fixture
+, django-phonenumber-field
+, fetchFromGitHub
+, phonenumbers
+, pytest
+, pytest-django
+, python
+, pythonOlder
+, pythonRelaxDepsHook
+, twilio
+}:
+
+buildPythonPackage rec {
+  pname = "django-twilio";
+  version = "0.14.3.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rdegges";
+    repo = "django-twilio";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I+9i1vQ4iv9TkKNkkC/1i7mc47/2GsPXP+MSj5177p8=";
+  };
+
+  nativeBuildInputs = [
+    django-dynamic-fixture
+    pytest
+    pytest-django
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "Django"
+  ];
+
+  propagatedBuildInputs = [
+    django
+    django-phonenumber-field
+    phonenumbers
+    twilio
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m pytest
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "django_twilio"
+  ];
+
+  meta = with lib; {
+    description = "Integrate Twilio into your Django apps with ease";
+    homepage = "https://github.com/rdegges/django-twilio";
+    changelog = "https://github.com/rdegges/django-twilio/releases/tag/v${version}";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a63f8797aacc..708095d1d044 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2622,6 +2622,8 @@ self: super: with self; {
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
+  django-dynamic-fixture = callPackage ../development/python-modules/django-dynamic-fixture { };
+
   django-dynamic-preferences = callPackage ../development/python-modules/django-dynamic-preferences { };
 
   django-encrypted-model-fields = callPackage ../development/python-modules/django-encrypted-model-fields { };
@@ -2777,6 +2779,8 @@ self: super: with self; {
 
   django-timezone-field = callPackage ../development/python-modules/django-timezone-field { };
 
+  django-twilio = callPackage ../development/python-modules/django-twilio { };
+
   django_treebeard = callPackage ../development/python-modules/django_treebeard { };
 
   django-two-factor-auth = callPackage ../development/python-modules/django-two-factor-auth { };
