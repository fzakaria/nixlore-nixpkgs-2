From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.snowflake-connector-python: 3.0.0 -> 3.0.2
Date: Sat, 19 Aug 2023 16:19:57 +0000
Message-ID: <250207.patch.2794c8c4e8e5@nixpkgs.nixlore.dev>
In-Reply-To: <250207@nixpkgs.nixlore.dev>
References: <250207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250207/commits/2794c8c4e8e5c2ed0a217b5f2ff803ba8162da58
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still appears to need setuptools present despite switching
to `packaging`

(cherry picked from commit fd4c28c894fa99855cf2404103e6eb370e70334c)
---
 .../python-modules/snowflake-connector-python/default.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 62eef704c2c2..792446b30cf1 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -9,6 +9,7 @@
 , filelock
 , idna
 , oscrypto
+, packaging
 , pycryptodomex
 , pyjwt
 , pyopenssl
@@ -22,14 +23,14 @@
 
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
@@ -66,12 +67,12 @@ buildPythonPackage rec {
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
 
