From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] python3Packages.traccar: 0.10.1 -> 1.0.0
Date: Wed, 03 Aug 2022 16:58:30 +0000
Message-ID: <185037.patch.e370a1d9bec4@nixpkgs.nixlore.dev>
In-Reply-To: <185037@nixpkgs.nixlore.dev>
References: <185037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185037/commits/e370a1d9bec4ee72fd5b2d8174ab83c32e99bb34
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytraccar/default.nix      | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytraccar/default.nix b/pkgs/development/python-modules/pytraccar/default.nix
index 9d55594c5727..b50d734d01a1 100644
--- a/pkgs/development/python-modules/pytraccar/default.nix
+++ b/pkgs/development/python-modules/pytraccar/default.nix
@@ -3,6 +3,8 @@
 , aresponses
 , buildPythonPackage
 , fetchFromGitHub
+, poetry-core
+, pydantic
 , pytestCheckHook
 , pytest-asyncio
 , pythonOlder
@@ -10,8 +12,8 @@
 
 buildPythonPackage rec {
   pname = "pytraccar";
-  version = "0.10.1";
-  format = "setuptools";
+  version = "1.0.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
@@ -19,11 +21,16 @@ buildPythonPackage rec {
     owner = "ludeeus";
     repo = pname;
     rev = version;
-    sha256 = "sha256-fqf7sckvq5GebgpDVVSgwHISu4/wntjc/WF9LFlXN2w=";
+    sha256 = "sha256-ngyLe6sbTTQ7n4WdV06OlQnn/vqkD+JUruyMYS1Ym+Q=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
   propagatedBuildInputs = [
     aiohttp
+    pydantic
   ];
 
   checkInputs = [
@@ -32,10 +39,14 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  pytestFlagsArray = [
+    "--asyncio-mode=legacy"
+  ];
+
   postPatch = ''
     # Upstream doesn't set version in the repo
-    substituteInPlace setup.py \
-      --replace 'version="master",' 'version="${version}",'
+    substituteInPlace pyproject.toml \
+      --replace 'version = "0"' 'version = "${version}"'
   '';
 
   pythonImportsCheck = [
