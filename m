From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-rapyd-modernauth: init at 0.0.4
Date: Tue, 13 Jun 2023 21:31:06 +0000
Message-ID: <237640.patch.805ed91d7f87@nixpkgs.nixlore.dev>
In-Reply-To: <237640@nixpkgs.nixlore.dev>
References: <237640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237640/commits/805ed91d7f87e48329868c867a8dd5cb1b33390a
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-rapyd-modernauth/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-rapyd-modernauth/default.nix

diff --git a/pkgs/development/python-modules/django-rapyd-modernauth/default.nix b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
new file mode 100644
index 000000000000..4aba85531c42
--- /dev/null
+++ b/pkgs/development/python-modules/django-rapyd-modernauth/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, asgiref
+, django
+, python
+, python-dotenv
+, pytz
+, setuptools
+, sqlparse
+, zipp
+}:
+
+buildPythonPackage rec {
+  pname = "django-rapyd-modernauth";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "karthicraghupathi";
+    repo = "django_rapyd_modernauth";
+    rev = "v${version}";
+    hash = "sha256-9IIW6Xsaj2+/SR2CIX4fnUHlAehmLulpBAC7YB3ZrZE=";
+  };
+
+  checkPhase = ''
+    runHook preCheck
+
+    echo 'LOG_LEVEL="INFO"' > .env
+    echo DJANGO_SECRET_KEY="$(base64 /dev/urandom | head -c50)" >> .env
+    ${python.interpreter} ./testrunner.py
+
+    runHook postCheck
+  '';
+
+  propagatedBuildInputs = [
+    asgiref
+    django
+    python-dotenv
+    pytz
+    setuptools
+    sqlparse
+    zipp
+  ];
+
+  pythonImportsCheck = [
+    "modernauth"
+  ];
+
+  meta = with lib; {
+    description = "A Django application that provides a custom User model where the username is the email address.";
+    homepage = "https://github.com/karthicraghupathi/django_rapyd_modernauth";
+    license = licenses.afl20;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 446eccfa1955..b58af75a9046 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2958,6 +2958,8 @@ self: super: with self; {
 
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
 
+  django-rapyd-modernauth = callPackage ../development/python-modules/django-rapyd-modernauth { };
+
   django-raster = callPackage ../development/python-modules/django-raster { };
 
   django-redis = callPackage ../development/python-modules/django-redis { };
