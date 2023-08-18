From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.snowflake-connector-python: 3.0.2 -> 3.1.0
Date: Fri, 18 Aug 2023 19:22:45 +0000
Message-ID: <250015.patch.f58f03daea6e@nixpkgs.nixlore.dev>
In-Reply-To: <250015@nixpkgs.nixlore.dev>
References: <250015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250015/commits/f58f03daea6eb305c94ee021cef533d7f7dc2663
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snowflake-connector-python/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index f250907999dd..a85fc4029fea 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -11,6 +11,7 @@
 , keyring
 , oscrypto
 , packaging
+, platformdirs
 , pycryptodomex
 , pyjwt
 , pyopenssl
@@ -18,20 +19,22 @@
 , pytz
 , requests
 , setuptools
+, sortedcontainers
+, tomlkit
 , typing-extensions
 , wheel
 }:
 
 buildPythonPackage rec {
   pname = "snowflake-connector-python";
-  version = "3.0.2";
+  version = "3.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wMLn7PMcnmaRzn/VbcLVw60dOzJAWTpkEw5HFrCncLY=";
+    hash = "sha256-+sUfxc72+dV5iqRg9ObePlPhoPx7kT0r2Yta6Aa8yDs=";
   };
 
   # snowflake-connector-python requires arrow 10.0.1, which we don't have in
@@ -58,6 +61,7 @@ buildPythonPackage rec {
     "pyOpenSSL"
     "charset-normalizer"
     "cryptography"
+    "platformdirs"
   ];
 
   propagatedBuildInputs = [
@@ -69,11 +73,14 @@ buildPythonPackage rec {
     idna
     oscrypto
     packaging
+    platformdirs
     pycryptodomex
     pyjwt
     pyopenssl
     pytz
     requests
+    sortedcontainers
+    tomlkit
     typing-extensions
   ];
 
