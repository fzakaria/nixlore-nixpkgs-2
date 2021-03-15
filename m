From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lowercase folders
Date: Mon, 15 Mar 2021 15:12:21 +0000
Message-ID: <116429.patch.c29deeadd40f@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/c29deeadd40f1dd04901388b0c8a19c2e490d78b
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../XStatic-Font-Awesome/default.nix          | 23 ------------------
 .../XStatic-asciinema-player/default.nix      | 24 -------------------
 .../xstatic-asciinema-player/default.nix      | 24 +++++++++++++++++++
 .../xstatic-font-awesome/default.nix          | 23 ++++++++++++++++++
 4 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/XStatic-Font-Awesome/default.nix
 delete mode 100644 pkgs/development/python-modules/XStatic-asciinema-player/default.nix
 create mode 100644 pkgs/development/python-modules/xstatic-asciinema-player/default.nix
 create mode 100644 pkgs/development/python-modules/xstatic-font-awesome/default.nix

diff --git a/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix b/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix
deleted file mode 100644
index 257f962f1dcd..000000000000
--- a/pkgs/development/python-modules/XStatic-Font-Awesome/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "XStatic-Font-Awesome";
-  version = "4.7.0.0";
-
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "e01fb480caaa7c7963dcb3328a4700e631bef6070db0e8b685816d220e685f6c";
-  };
-
-  doCheck = false; # pypi version doesn't include tests
-
-  meta = {
-    description = "Font Awesome icons packaged for setuptools";
-    longDescription = ''
-        Font Awesome icons packaged for setuptools
-    '';
-    homepage = "https://opendev.org/openstack/xstatic-font-awesome";
-    license = lib.licenses.ofl;
-  };
-}
diff --git a/pkgs/development/python-modules/XStatic-asciinema-player/default.nix b/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
deleted file mode 100644
index bf5266c20ed0..000000000000
--- a/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "XStatic-asciinema-player";
-  version = "2.6.1.1";
-
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "c80e960b4ebb4adf360e6e92b5a08a756ad106198d7a6b307ad20ef22a1d7dcc";
-  };
-
-  doCheck = false; # pypi version doesn't include tests
-
-  meta = {
-    description = "asciinema-player packaged for setuptools";
-    longDescription = ''
-      Web player for terminal session recordings (as produced by asciinema recorder)
-      that you can use on your website by simply adding <asciinema-player> tag
-    '';
-    homepage = "https://github.com/asciinema/asciinema-player";
-    license = lib.licenses.apache;
-  };
-}
diff --git a/pkgs/development/python-modules/xstatic-asciinema-player/default.nix b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
new file mode 100644
index 000000000000..bf5266c20ed0
--- /dev/null
+++ b/pkgs/development/python-modules/xstatic-asciinema-player/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "XStatic-asciinema-player";
+  version = "2.6.1.1";
+
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c80e960b4ebb4adf360e6e92b5a08a756ad106198d7a6b307ad20ef22a1d7dcc";
+  };
+
+  doCheck = false; # pypi version doesn't include tests
+
+  meta = {
+    description = "asciinema-player packaged for setuptools";
+    longDescription = ''
+      Web player for terminal session recordings (as produced by asciinema recorder)
+      that you can use on your website by simply adding <asciinema-player> tag
+    '';
+    homepage = "https://github.com/asciinema/asciinema-player";
+    license = lib.licenses.apache;
+  };
+}
diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
new file mode 100644
index 000000000000..257f962f1dcd
--- /dev/null
+++ b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "XStatic-Font-Awesome";
+  version = "4.7.0.0";
+
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "e01fb480caaa7c7963dcb3328a4700e631bef6070db0e8b685816d220e685f6c";
+  };
+
+  doCheck = false; # pypi version doesn't include tests
+
+  meta = {
+    description = "Font Awesome icons packaged for setuptools";
+    longDescription = ''
+        Font Awesome icons packaged for setuptools
+    '';
+    homepage = "https://opendev.org/openstack/xstatic-font-awesome";
+    license = lib.licenses.ofl;
+  };
+}
