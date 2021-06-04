From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.mautrix: 0.8.17 -> 0.9.3
Date: Fri, 04 Jun 2021 22:31:53 +0000
Message-ID: <125742.patch.cc7d76273969@nixpkgs.nixlore.dev>
In-Reply-To: <125742@nixpkgs.nixlore.dev>
References: <125742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125742/commits/cc7d76273969606ed65ab8941b398bd0756d3fbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mautrix/default.nix        | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 6a6e35367331..8db0b42fb169 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -1,28 +1,48 @@
-{ lib, buildPythonPackage, fetchPypi, aiohttp, pythonOlder
-, sqlalchemy, ruamel_yaml, CommonMark, lxml
+{ lib
+, aiohttp
+, asyncpg
+, attrs
+, buildPythonPackage
+, CommonMark
+, fetchPypi
+, lxml
+, prometheus_client
+, pycryptodome
+, python_magic
+, python-olm
+, pythonOlder
+, ruamel-yaml
+, sqlalchemy
+, unpaddedbase64
+, yarl
 }:
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.8.17";
+  version = "0.9.3";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9a15a8e39f9d0b36c91dfe0f5dd1efc8752cc1d317057840a3dbffd6ee90e068";
+    sha256 = "sha256-pl0juS9bK9Pl+Uk/X375RUq9/w6RQbwL+Jlzj2RN+jU=";
   };
 
   propagatedBuildInputs = [
     aiohttp
-
-    # defined in optional-requirements.txt
-    sqlalchemy
-    ruamel_yaml
+    asyncpg
+    attrs
     CommonMark
     lxml
+    prometheus_client
+    pycryptodome
+    python_magic
+    python-olm
+    ruamel-yaml
+    sqlalchemy
+    unpaddedbase64
+    yarl
   ];
 
-  disabled = pythonOlder "3.7";
-
   # no tests available
   doCheck = false;
 
@@ -30,7 +50,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/tulir/mautrix-python";
-    description = "A Python 3 asyncio Matrix framework.";
+    description = "Python Matrix framework";
     license = licenses.mpl20;
     maintainers = with maintainers; [ nyanloutre ma27 ];
   };
