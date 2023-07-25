From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.django-ordered-model: init at 3.7.4
Date: Tue, 25 Jul 2023 12:02:32 +0000
Message-ID: <245371.patch.39b79c104f9e@nixpkgs.nixlore.dev>
In-Reply-To: <245371@nixpkgs.nixlore.dev>
References: <245371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245371/commits/39b79c104f9e210157a78b0e09d9a19c70947100
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-ordered-model/default.nix          | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-ordered-model/default.nix

diff --git a/pkgs/development/python-modules/django-ordered-model/default.nix b/pkgs/development/python-modules/django-ordered-model/default.nix
new file mode 100644
index 000000000000..351a0e1c2bfc
--- /dev/null
+++ b/pkgs/development/python-modules/django-ordered-model/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
+
+# buildtime
+, setuptools
+
+# runtime
+, django
+
+# tests
+, python
+, djangorestframework
+}:
+
+buildPythonPackage rec {
+  pname = "django-ordered-model";
+  version = "3.7.4";
+  format = "pyproject";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8li5diUlwApTAJ6C+Li/KjqjFei0U+KB6P27/iuMs7o=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  checkInputs = [
+    djangorestframework
+  ];
+
+  propagatedBuildInputs = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m django test --settings tests.settings
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "ordered_model" ];
+
+  meta = with lib; {
+    description = "Allow models to be ordered and provide a simple admin interface for reordering them.";
+    homepage = "https://github.com/django-ordered-model/django-ordered-model";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jluttine ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 58ef196fe472..f19b83e30e50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2873,6 +2873,8 @@ self: super: with self; {
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
+  django-ordered-model = callPackage ../development/python-modules/django-ordered-model { };
+
   django-otp = callPackage ../development/python-modules/django-otp { };
 
   django-paintstore = callPackage ../development/python-modules/django-paintstore { };
