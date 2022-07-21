From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python310Packages.python-dbusmock: 0.28.1 -> 0.28.2
Date: Thu, 21 Jul 2022 21:59:00 +0000
Message-ID: <182386.patch.ab7cd518ad00@nixpkgs.nixlore.dev>
In-Reply-To: <182386@nixpkgs.nixlore.dev>
References: <182386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182386/commits/ab7cd518ad0002124259ccec486e7abe4874a53a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-dbusmock/default.nix               | 43 +++++++++++--------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index ca71b32449cc..7be5389b21ac 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -6,29 +6,46 @@
 , dbus
 , dbus-python
 , pygobject3
-, which
-, pyflakes
-, pycodestyle
 , bluez
 , networkmanager
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "python-dbusmock";
-  version = "0.28.1";
+  version = "0.28.2";
 
   src = fetchFromGitHub {
     owner = "martinpitt";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-r4WAMj+ROrFHJ5kcZ32mArI9+tYakKgIcEgDcD0hTFo=";
+    sha256 = "sha256-GQU3aenqn61Flb4i+zXXwVJFx1TMb5h8AScv/k6rs/A=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'dbus-python' ""
+    substituteInPlace pyproject.toml \
+      --replace '"dbus-python"' ""
   '';
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    dbus-python
+  ];
+
+  checkInputs = [
+    dbus
+    pygobject3
+    bluez
+    (lib.getOutput "test" bluez)
+    networkmanager
+    nose
+  ];
+
   # TODO: Get the rest of these tests running?
   NOSE_EXCLUDE = lib.concatStringsSep "," [
     "test_bluez4" # NixOS ships BlueZ5
@@ -52,18 +69,6 @@ buildPythonPackage rec {
     # "test_networkmanager"
   ];
 
-  propagatedBuildInputs = [
-    dbus-python
-  ];
-
-  checkInputs = [
-    dbus
-    pygobject3
-    bluez
-    (lib.getOutput "test" bluez)
-    networkmanager
-    nose
-  ];
 
   checkPhase = ''
     runHook preCheck
