From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.snowflake-connector-python: 3.0.0 -> 3.0.2
Date: Fri, 18 Aug 2023 19:22:44 +0000
Message-ID: <250015.patch.fd4c28c894fa@nixpkgs.nixlore.dev>
In-Reply-To: <250015@nixpkgs.nixlore.dev>
References: <250015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250015/commits/fd4c28c894fa99855cf2404103e6eb370e70334c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still appears to need setuptools present despite switching
to `packaging`
---
 .../python-modules/snowflake-connector-python/default.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index f5c929581a1c..f250907999dd 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -10,6 +10,7 @@
 , idna
 , keyring
 , oscrypto
+, packaging
 , pycryptodomex
 , pyjwt
 , pyopenssl
@@ -23,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "snowflake-connector-python";
-  version = "3.0.0";
+  version = "3.0.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F0EbgRSS/kYKUDPhf6euM0eLqIqVjQsHC6C9ZZSRCIE=";
+    hash = "sha256-wMLn7PMcnmaRzn/VbcLVw60dOzJAWTpkEw5HFrCncLY=";
   };
 
   # snowflake-connector-python requires arrow 10.0.1, which we don't have in
@@ -67,12 +68,12 @@ buildPythonPackage rec {
     filelock
     idna
     oscrypto
+    packaging
     pycryptodomex
     pyjwt
     pyopenssl
     pytz
     requests
-    setuptools
     typing-extensions
   ];
 
