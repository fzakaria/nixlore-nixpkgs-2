From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.marshmallow2: init at 2.21.0
Date: Sat, 14 Nov 2020 21:10:11 +0000
Message-ID: <103841.patch.2c906fcd3fdf@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/2c906fcd3fdff78887580a131609c52e220a0296
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant has been added for paperspace/gradient which requires and
old version of this library

(cherry picked from commit 7476483027be7be57aaa5dbe1c923be092e0d46c)
---
 .../python-modules/marshmallow/2.nix          | 14 +++++++++++
 .../python-modules/marshmallow/default.nix    | 25 ++++++++++---------
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 29 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/development/python-modules/marshmallow/2.nix

diff --git a/pkgs/development/python-modules/marshmallow/2.nix b/pkgs/development/python-modules/marshmallow/2.nix
new file mode 100644
index 000000000000..c252d26e36f6
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow/2.nix
@@ -0,0 +1,14 @@
+{ lib, marshmallow
+, buildPythonPackage, fetchPypi
+, dateutil, simplejson, isPy27, pytest
+, pytz
+}:
+
+marshmallow.overrideAttrs (_: rec {
+  version = "2.21.0";
+  src = fetchPypi {
+    pname = "marshmallow";
+    inherit version;
+    sha256 = "6TkMDIBDfXoC2E49FjXcIPN6i8sUnKRD2TeRvcaD8o0=";
+  };
+})
diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index afc378d4aaa8..ff7ac2d6535b 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -1,5 +1,6 @@
-{ lib, buildPythonPackage, fetchPypi,
-  dateutil, simplejson, isPy27
+{ lib, buildPythonPackage, fetchPypi
+, dateutil, simplejson, isPy27, pytest
+, pytz
 }:
 
 buildPythonPackage rec {
@@ -7,15 +8,6 @@ buildPythonPackage rec {
   version = "3.9.1";
   disabled = isPy27;
 
-  meta = {
-    homepage = "https://github.com/marshmallow-code/marshmallow";
-    description = ''
-      A lightweight library for converting complex objects to and from
-      simple Python datatypes.
-    '';
-    license = lib.licenses.mit;
-  };
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "73facc37462dfc0b27f571bdaffbef7709e19f7a616beb3802ea425b07843f4e";
@@ -23,5 +15,14 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ dateutil simplejson ];
 
-  doCheck = false;
+  checkInputs = [ pytest pytz ];
+
+  pythonImportCheck = [ "marshmallow" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/marshmallow-code/marshmallow";
+    description = "lightweight library for converting complex objects to and from simple Python datatypes.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ freezeboy ];
+  };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c794bfba58f..023abc712d13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3746,6 +3746,8 @@ in {
 
   marshmallow = callPackage ../development/python-modules/marshmallow { };
 
+  marshmallow2 = callPackage ../development/python-modules/marshmallow/2.nix { };
+
   marshmallow-enum = callPackage ../development/python-modules/marshmallow-enum { };
 
   marshmallow-polyfield = callPackage ../development/python-modules/marshmallow-polyfield { };
