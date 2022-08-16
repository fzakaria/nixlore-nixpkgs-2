From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python310Packages.google: init at 3.0.0
Date: Tue, 16 Aug 2022 08:45:53 +0000
Message-ID: <186915.patch.97337ebf3a0e@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/97337ebf3a0ef9873776a089dc615fd21296a1f0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bugwarrior/default.nix     |  2 ++
 .../python-modules/google/default.nix         | 24 +++++++++++++++++++
 .../python-modules/pyac/default.nix           | 20 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 4 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/google/default.nix
 create mode 100644 pkgs/development/python-modules/pyac/default.nix

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 8217153194d7..339e93a1bb17 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -27,6 +27,7 @@
 , python-debianbts
 , typing-extensions
 , pyac
+, google
 }:
 
 buildPythonPackage rec {
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     click
     dogpile-cache
     future
+    google
     jinja2
     jira
     keyring
diff --git a/pkgs/development/python-modules/google/default.nix b/pkgs/development/python-modules/google/default.nix
new file mode 100644
index 000000000000..37bb644e9dc3
--- /dev/null
+++ b/pkgs/development/python-modules/google/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, beautifulsoup4
+}:
+
+buildPythonPackage rec {
+  pname = "google";
+  version = "3.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-FDUwEi7lEwUJrV6YnwUS98shiy1O3br7rUD9EOjYzL4=";
+  };
+
+  propagatedBuildInputs = [ beautifulsoup4 ];
+
+  meta = with lib; {
+    description = "Python bindings to the Google search engine";
+    homepage = "http://breakingcode.wordpress.com";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyac/default.nix b/pkgs/development/python-modules/pyac/default.nix
new file mode 100644
index 000000000000..a628183ebf44
--- /dev/null
+++ b/pkgs/development/python-modules/pyac/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "pyac";
+  version = "0.1.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-+TaBzbvuJaYAZKDidE5irDcRa0ZXtnUdlIRWvCf4mjs=";
+  };
+
+  pythonImportsCheck = [ "pyac" ];
+
+  meta = with lib; {
+    description = "Library for activeCollab 3.x/4.x";
+    homepage = "https://github.com/kostajh/pyac";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93fb5c5b5ce2..5d5ac206bc49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3697,6 +3697,8 @@ in {
 
   goodwe = callPackage ../development/python-modules/goodwe { };
 
+  google = callPackage ../development/python-modules/google { };
+
   google-api-core = callPackage ../development/python-modules/google-api-core { };
 
   google-api-python-client = callPackage ../development/python-modules/google-api-python-client { };
@@ -7218,6 +7220,8 @@ in {
 
   py4j = callPackage ../development/python-modules/py4j { };
 
+  pyac = callPackage ../development/python-modules/pyac { };
+
   pyacoustid = callPackage ../development/python-modules/pyacoustid { };
 
   pyads = callPackage ../development/python-modules/pyads { };
