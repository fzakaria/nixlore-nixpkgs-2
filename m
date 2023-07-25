From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python310Packages.django-environ: normalize dirname
Date: Tue, 25 Jul 2023 14:07:29 +0000
Message-ID: <245390.patch.095369e5578a@nixpkgs.nixlore.dev>
In-Reply-To: <245390@nixpkgs.nixlore.dev>
References: <245390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245390/commits/095369e5578a521b72ebdd259d9fe9472829d9ed
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-environ/default.nix | 27 +++++++++++++++++++
 .../python-modules/django_environ/default.nix | 27 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-environ/default.nix
 delete mode 100644 pkgs/development/python-modules/django_environ/default.nix

diff --git a/pkgs/development/python-modules/django-environ/default.nix b/pkgs/development/python-modules/django-environ/default.nix
new file mode 100644
index 000000000000..bb3cd1acf7ce
--- /dev/null
+++ b/pkgs/development/python-modules/django-environ/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, django
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "django-environ";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-v/U4FTMFYyjJrAL3F5C9W/HOqBsb7rZI8ouByeg+CiE=";
+  };
+
+  # The testsuite fails to modify the base environment
+  doCheck = false;
+  propagatedBuildInputs = [ django six ];
+
+  meta = with lib; {
+    description = "Utilize environment variables to configure your Django application";
+    homepage = "https://github.com/joke2k/django-environ/";
+    license = licenses.mit;
+  };
+
+}
diff --git a/pkgs/development/python-modules/django_environ/default.nix b/pkgs/development/python-modules/django_environ/default.nix
deleted file mode 100644
index bb3cd1acf7ce..000000000000
--- a/pkgs/development/python-modules/django_environ/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, django
-, six
-}:
-
-buildPythonPackage rec {
-  pname = "django-environ";
-  version = "0.9.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-v/U4FTMFYyjJrAL3F5C9W/HOqBsb7rZI8ouByeg+CiE=";
-  };
-
-  # The testsuite fails to modify the base environment
-  doCheck = false;
-  propagatedBuildInputs = [ django six ];
-
-  meta = with lib; {
-    description = "Utilize environment variables to configure your Django application";
-    homepage = "https://github.com/joke2k/django-environ/";
-    license = licenses.mit;
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a42d32ae81b3..bb6181631a99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2805,7 +2805,7 @@ self: super: with self; {
 
   django-encrypted-model-fields = callPackage ../development/python-modules/django-encrypted-model-fields { };
 
-  django-environ = callPackage ../development/python-modules/django_environ { };
+  django-environ = callPackage ../development/python-modules/django-environ { };
 
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
