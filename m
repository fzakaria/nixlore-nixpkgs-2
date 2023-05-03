From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sabctools: 5.4.4 -> 7.0.2
Date: Wed, 03 May 2023 01:27:21 +0000
Message-ID: <229573.patch.30128e99002c@nixpkgs.nixlore.dev>
In-Reply-To: <229573@nixpkgs.nixlore.dev>
References: <229573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229573/commits/30128e99002c6b2582cc9c03ac3cfb80312bcf3c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sabnzbd/sabctools/releases/tag/v6.0.0
https://github.com/sabnzbd/sabctools/releases/tag/v6.1.0
https://github.com/sabnzbd/sabctools/releases/tag/v6.1.1
https://github.com/sabnzbd/sabctools/releases/tag/v6.1.2
https://github.com/sabnzbd/sabctools/releases/tag/v7.0.0
https://github.com/sabnzbd/sabctools/releases/tag/v7.0.1
https://github.com/sabnzbd/sabctools/releases/tag/v7.0.2

This renames the package from sabyenc3 to sabctools, as well as updates
the license information per [0].

[0]: https://github.com/sabnzbd/sabctools/commit/5ade25e2c3ee00e7d20faaca0f872af332cb08ba
---
 .../python-modules/sabctools/default.nix      | 32 +++++++++++++++++++
 .../python-modules/sabyenc3/default.nix       | 32 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/sabctools/default.nix
 delete mode 100644 pkgs/development/python-modules/sabyenc3/default.nix

diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
new file mode 100644
index 000000000000..50f2eb340827
--- /dev/null
+++ b/pkgs/development/python-modules/sabctools/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "sabctools";
+  version = "7.0.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-AB5/McuOIDkhu7rtb3nFaqOTx3zwm92+3NEnH5HjzBo=";
+  };
+
+  # Tests are not included in pypi distribution
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "sabctools"
+  ];
+
+  meta = with lib; {
+    description = "C implementations of functions for use within SABnzbd";
+    homepage = "https://github.com/sabnzbd/sabctools";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ lovek323 ];
+  };
+}
diff --git a/pkgs/development/python-modules/sabyenc3/default.nix b/pkgs/development/python-modules/sabyenc3/default.nix
deleted file mode 100644
index 19bd3d36fc46..000000000000
--- a/pkgs/development/python-modules/sabyenc3/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, fetchPypi
-, buildPythonPackage
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "sabyenc3";
-  version = "5.4.4";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-89ZfKnC8sT7xvq4P9rs7aa2uGElwNfjNT/5OWvGqL0E=";
-  };
-
-  # Tests are not included in pypi distribution
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "sabyenc3"
-  ];
-
-  meta = with lib; {
-    description = "yEnc Decoding for Python 3";
-    homepage = "https://github.com/sabnzbd/sabyenc/";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ lovek323 ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2bb0ced484..4d63bb08e704 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10582,7 +10582,7 @@ self: super: with self; {
 
   s3-credentials = callPackage ../development/python-modules/s3-credentials { };
 
-  sabyenc3 = callPackage ../development/python-modules/sabyenc3 { };
+  sabctools = callPackage ../development/python-modules/sabctools { };
 
   sabyenc = callPackage ../development/python-modules/sabyenc { };
 
