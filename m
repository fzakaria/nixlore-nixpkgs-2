From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp-socks: 0.8.1 -> 0.8.4
Date: Wed, 04 Oct 2023 14:30:18 +0000
Message-ID: <259006.patch.6ea22d846258@nixpkgs.nixlore.dev>
In-Reply-To: <259006@nixpkgs.nixlore.dev>
References: <259006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259006/commits/6ea22d8462587f415cd15fdcd798e544af08fb1d
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-socks/default.nix  | 43 ++++++++++++++-----
 1 file changed, 32 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
index 9b157264a7e9..f04c2b477e0a 100644
--- a/pkgs/development/python-modules/aiohttp-socks/default.nix
+++ b/pkgs/development/python-modules/aiohttp-socks/default.nix
@@ -1,22 +1,43 @@
-{ lib, fetchPypi, buildPythonPackage, pythonOlder, aiohttp, python-socks, attrs }:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pythonOlder
+, aiohttp
+, python-socks
+, attrs
+, pytestCheckHook
+, pytest-asyncio
+, trustme
+, flask
+, anyio
+, tiny-proxy
+}:
 
 buildPythonPackage rec {
   pname = "aiohttp-socks";
-  version = "0.8.1";
+  version = "0.8.4";
 
-  src = fetchPypi {
-    inherit version;
-    pname = "aiohttp_socks";
-    hash = "sha256-duWEJDS5Ts3EWNRZ8MJcD7buMh3FRKA+bJiO3P7QWz0=";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "romis2012";
+    repo = "aiohttp-socks";
+    rev = "v${version}";
+    hash = "sha256-KQeZxwxvWvjS24DoS6G/AIZ9tCpZZtnpJ8adVB+TQpA=";
   };
 
-  propagatedBuildInputs = [ aiohttp attrs python-socks ];
+  propagatedBuildInputs = [ aiohttp python-socks ];
 
-  # Checks needs internet access
-  doCheck = false;
-  pythonImportsCheck = [ "aiohttp_socks" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    trustme
+    flask
+    anyio
+    tiny-proxy
+  ];
 
-  disabled = pythonOlder "3.5.3";
+  pythonImportsCheck = [ "aiohttp_socks" ];
 
   meta = {
     description = "SOCKS proxy connector for aiohttp";
