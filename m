From: "Sebastiaan-Alvarez-Rodriguez" <sebastiaanalva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Added django-nonefield package (with django-nine dependency)
Date: Sun, 15 Jan 2023 00:17:09 +0000
Message-ID: <210794.patch.8184cab4a87f@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794/commits/8184cab4a87f8244012556b421a1eb300069aee0
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/django-nine/default.nix    | 30 +++++++++++++++
 .../django-nonefield/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++
 4 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-nine/default.nix
 create mode 100644 pkgs/development/python-modules/django-nonefield/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33a26278f8c6..00c3f7d4f8c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12723,6 +12723,11 @@
     githubId = 19472270;
     name = "Sebastian";
   };
+  sebastiaan = {
+    name = "Sebastiaan Alvarez Rodriguez";
+    email = "sebastiaanalva@gmail.com";
+    github = "Sebastiaan-Alvarez-Rodriguez";
+  };
   sebastianblunt = {
     name = "Sebastian Blunt";
     email = "nix@sebastianblunt.com";
diff --git a/pkgs/development/python-modules/django-nine/default.nix b/pkgs/development/python-modules/django-nine/default.nix
new file mode 100644
index 000000000000..50e29795c733
--- /dev/null
+++ b/pkgs/development/python-modules/django-nine/default.nix
@@ -0,0 +1,30 @@
+{ lib
+# Dependencies
+, django
+# Build
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "django-nine";
+  version = "0.2.7";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ME4Pg86lo1NZN1/JGdAPmRe2VcHTiCRMv8c2P1lIkXc=";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  # No tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "version checking library for Django.";
+    homepage = "https://pypi.org/project/django-nine/";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ sebastiaan ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/django-nonefield/default.nix b/pkgs/development/python-modules/django-nonefield/default.nix
new file mode 100644
index 000000000000..299aeddd046e
--- /dev/null
+++ b/pkgs/development/python-modules/django-nonefield/default.nix
@@ -0,0 +1,37 @@
+{ lib
+# Dependencies
+, django
+, unidecode
+, django-nine
+# Build
+, buildPythonPackage
+, fetchPypi
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "django-nonefield";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-lgDsayxL0J8YW6ykkoXogDCSJJ6BZaAvUKy+oLt1JBM=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    django-nine
+    unidecode
+    wheel
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "None field for Django.";
+    homepage = "https://pypi.org/project/django-nonefield/";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ sebastiaan ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78df192f7fb0..9f91890218c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2541,6 +2541,8 @@ self: super: with self; {
 
   django-filter = callPackage ../development/python-modules/django-filter { };
 
+  django-fobi = callPackage ../development/python-modules/django-fobi { };
+
   django-formtools = callPackage ../development/python-modules/django-formtools { };
 
   django-graphiql-debug-toolbar = callPackage ../development/python-modules/django-graphiql-debug-toolbar { };
@@ -2584,6 +2586,10 @@ self: super: with self; {
 
   django-mptt = callPackage ../development/python-modules/django-mptt { };
 
+  django-nine = callPackage ../development/python-modules/django-nine { };
+
+  django-nonefield = callPackage ../development/python-modules/django-nonefield { };
+
   django_nose = callPackage ../development/python-modules/django_nose { };
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
