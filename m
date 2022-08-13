From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.oci: 2.75.0 -> 2.78.0
Date: Sat, 13 Aug 2022 19:45:35 +0000
Message-ID: <186486.patch.d0208eadad30@nixpkgs.nixlore.dev>
In-Reply-To: <186486@nixpkgs.nixlore.dev>
References: <186486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186486/commits/d0208eadad300980fff67abc405e7508219df411
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 205cd78757e4..e136ed354e3f 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , certifi
 , circuitbreaker
-, configparser
 , cryptography
 , fetchFromGitHub
 , pyopenssl
@@ -13,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.75.0";
+  version = "2.78.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -22,13 +21,12 @@ buildPythonPackage rec {
     owner = "oracle";
     repo = "oci-python-sdk";
     rev = "refs/tags/v${version}";
-    hash = "sha256-dr95RHM8h2JIqkaey7E9DzbTLfLlCCUL1ZmTIH4mBRw=";
+    hash = "sha256-24V9vfuNMxvC5iqluW4xz7WICXbQA89xmiAH6tIDRw0=";
   };
 
   propagatedBuildInputs = [
     certifi
     circuitbreaker
-    configparser
     cryptography
     pyopenssl
     python-dateutil
@@ -37,9 +35,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "configparser==4.0.2 ; python_version < '3'" "configparser" \
-      --replace "cryptography>=3.2.1,<=3.4.7" "cryptography" \
-      --replace "pyOpenSSL>=17.5.0,<=19.1.0" "pyOpenSSL"
+      --replace "configparser==4.0.2 ; python_version < '3'" "" \
+      --replace "cryptography>=3.2.1,<=37.0.2" "cryptography" \
+      --replace "pyOpenSSL>=17.5.0,<=22.0.0" "pyOpenSSL"
   '';
 
   # Tests fail: https://github.com/oracle/oci-python-sdk/issues/164
