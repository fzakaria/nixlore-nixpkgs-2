From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackage.uvicorn 0.11.5 -> 0.12.2
Date: Mon, 16 Nov 2020 22:45:43 +0000
Message-ID: <104006.patch.2f4e88794407@nixpkgs.nixlore.dev>
In-Reply-To: <104006@nixpkgs.nixlore.dev>
References: <104006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104006/commits/2f4e887944071e7e32f4e8401b0b2c5d83841183
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix tests on darwin
---
 .../python-modules/uvicorn/default.nix        | 39 ++++++++++++-------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index ddf98d2d4921..0d56c35b62b2 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
 , click
 , h11
@@ -7,21 +8,26 @@
 , uvloop
 , websockets
 , wsproto
-, pytest
+, pytestCheckHook
 , requests
 , isPy27
+, trustme
+, pyyaml
+, typing-extensions
+, pytest-mock
 }:
 
 buildPythonPackage rec {
   pname = "uvicorn";
-  version = "0.11.5";
+  version = "0.12.2";
   disabled = isPy27;
 
+  # PyPi doesn't have tests bundled
   src = fetchFromGitHub {
     owner = "encode";
     repo = pname;
     rev = version;
-    sha256 = "0cf0vw6kzxwlkvk5gw85wv3kg1kdil0wkq3s7rmxpvrk6gjk8jvq";
+    sha256 = "02ly3ffqzmd90n8wrf2073y98v9f33sc44mx6zx578hlz14pxclr";
   };
 
   propagatedBuildInputs = [
@@ -31,19 +37,24 @@ buildPythonPackage rec {
     uvloop
     websockets
     wsproto
+  ] ++ lib.optional (pythonOlder "3.8") [ typing-extensions ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-mock
+    pyyaml
+    requests
+    trustme
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "h11==0.8.*" "h11" \
-      --replace "httptools==0.0.13" "httptools"
-  '';
-
-  checkInputs = [ pytest requests ];
-  # watchgod required the watchgod package, which isn't available in nixpkgs
-  checkPhase = ''
-    pytest --ignore=tests/supervisors/test_watchgodreload.py
-  '';
+  pythonImportsCheck = [ "uvicorn" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pytestFlagsArray = [
+    # watchgod required the watchgod package, which isn't available in nixpkgs
+    "--ignore=tests/supervisors/test_watchgodreload.py"
+  ];
 
   meta = with lib; {
     homepage = "https://www.uvicorn.org/";
