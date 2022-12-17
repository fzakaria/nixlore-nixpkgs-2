From: "JB Gosselin" <1536838+dennajort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ctap-keyring-device: init at 1.0.6
Date: Sat, 17 Dec 2022 02:51:35 +0000
Message-ID: <206473.patch.752b113dec88@nixpkgs.nixlore.dev>
In-Reply-To: <206473@nixpkgs.nixlore.dev>
References: <206473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206473/commits/752b113dec884334bbe041b01ba8847dffead056
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../ctap-keyring-device/default.nix           | 35 +++++++++++--------
 2 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d51ea84e9efb..c7203da8747c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3390,6 +3390,12 @@
     githubId = 62989;
     name = "Demyan Rogozhin";
   };
+  dennajort = {
+    email = "1536838+dennajort@users.noreply.github.com";
+    github = "dennajort";
+    githubId = 1536838;
+    name = "JB Gosselin";
+  };
   derchris = {
     email = "derchris@me.com";
     github = "derchrisuk";
diff --git a/pkgs/development/python-modules/ctap-keyring-device/default.nix b/pkgs/development/python-modules/ctap-keyring-device/default.nix
index 459592c30296..6ce694f337fa 100644
--- a/pkgs/development/python-modules/ctap-keyring-device/default.nix
+++ b/pkgs/development/python-modules/ctap-keyring-device/default.nix
@@ -1,36 +1,43 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-# , six
-# , cryptography
-# , mock
-# , pyfakefs
-# , unittestCheckHook
+, fido2
+, keyring
+, cryptography
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "ctap-keyring-device";
   version = "1.0.6";
-  format = "wheel";
+  format = "pyproject";
 
   src = fetchPypi {
-    inherit version format;
-    pname = "ctap_keyring_device";
-    sha256 = "sha256-EsCKq9YDGL1CI+69EkY+l5uOv+w2xZQwWbLsoibtFCc=";
+    inherit version pname;
+    sha256 = "sha256-pEJkuz0wxKt2PkowmLE2YC+HPYa2ZiENK7FAW14Ec/Y=";
   };
 
-  # propagatedBuildInputs = [ six cryptography ];
+  # removing optional dependency needing pyobjc
+  postPatch = ''
+    substituteInPlace setup.cfg --replace "pyobjc-framework-LocalAuthentication >= 7.1; platform_system=='Darwin'" ""
+  '';
 
-  # checkInputs = [ unittestCheckHook mock pyfakefs ];
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
-  # unittestFlagsArray = [ "-v" ];
+  propagatedBuildInputs = [
+    keyring
+    fido2
+    cryptography
+  ];
 
-  # pythonImportsCheck = [ "fido2" ];
+  pythonImportsCheck = [ "ctap_keyring_device" ];
 
   meta = with lib; {
     description = "CTAP (client-to-authenticator-protocol) device backed by python's keyring library";
     homepage = "https://github.com/dany74q/ctap-keyring-device";
     license = licenses.mit;
-    maintainers = with maintainers; [ prusnak ];
+    maintainers = with maintainers; [ dennajort ];
   };
 }
