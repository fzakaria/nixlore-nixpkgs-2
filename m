From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.volvooncall: add patch to remove asynctest
Date: Sat, 28 Jan 2023 18:19:55 +0000
Message-ID: <213198.patch.a78ac90bfe2c@nixpkgs.nixlore.dev>
In-Reply-To: <213198@nixpkgs.nixlore.dev>
References: <213198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213198/commits/a78ac90bfe2c0e3e79ed408fb9b0cd264a5bc106
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/volvooncall/default.nix    | 42 ++++++++++++-------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index 604901c8da7e..f3df712c3d51 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -1,34 +1,43 @@
 { lib
+, aiohttp
+, amqtt
 , buildPythonPackage
-, pythonOlder
+, certifi
+, docopt
 , fetchFromGitHub
-, setuptools
+, fetchpatch
 , geopy
-, docopt
-, certifi
-, amqtt
-, websockets
-, aiohttp
-, pytestCheckHook
-, asynctest
+, mock
 , pytest-asyncio
+, pytestCheckHook
+, pythonOlder
+, setuptools
+, websockets
 }:
 
 buildPythonPackage rec {
   pname = "volvooncall";
   version = "0.10.1";
+  format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
-  format = "setuptools";
-
   src = fetchFromGitHub {
     owner = "molobrakos";
     repo = "volvooncall";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-udYvgKj7Rlc/hA86bbeBfnoVRjKkXT4TwpceWz226cU=";
   };
 
+  patches = [
+    # Remove async, https://github.com/molobrakos/volvooncall/pull/92
+    (fetchpatch {
+      name = "remove-asnyc.patch";
+      url = "https://github.com/molobrakos/volvooncall/commit/ef0df403250288c00ed4c600e9dfa79dcba8941e.patch";
+      hash = "sha256-U+hM7vzD9JSEUumvjPSLpVQcc8jAuZHG3/1dQ3wnIcA=";
+    })
+  ];
+
   propagatedBuildInputs = [
     aiohttp
   ];
@@ -45,17 +54,20 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [
-    asynctest
+  checkInputs = [
+    mock
     pytest-asyncio
     pytestCheckHook
   ] ++ passthru.optional-dependencies.mqtt;
 
-  pythonImportsCheck = [ "volvooncall" ];
+  pythonImportsCheck = [
+    "volvooncall"
+  ];
 
   meta = with lib; {
     description = "Retrieve information from the Volvo On Call web service";
     homepage = "https://github.com/molobrakos/volvooncall";
+    changelog = "https://github.com/molobrakos/volvooncall/releases/tag/v${version}";
     license = licenses.unlicense;
     maintainers = with maintainers; [ dotlambda ];
   };
