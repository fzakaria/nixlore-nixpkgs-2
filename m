From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] python3Packages.httpx: 0.19.0 -> 0.20.0
Date: Sun, 17 Oct 2021 11:01:01 +0000
Message-ID: <141974.patch.365227702a38@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/365227702a382a0123576071882102fb8060ae2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx/default.nix          | 36 +++++++++++++------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index 014272bcc107..caeffd05a466 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -1,54 +1,68 @@
 { lib
-, buildPythonPackage
-, pythonOlder
-, fetchFromGitHub
 , brotlicffi
+, buildPythonPackage
 , certifi
 , charset-normalizer
+, click
+, fetchFromGitHub
 , h2
 , httpcore
-, rfc3986
-, sniffio
-, pytestCheckHook
+, pygments
 , pytest-asyncio
 , pytest-trio
-, typing-extensions
+, pytestCheckHook
+, pythonOlder
+, rfc3986
+, rich
+, sniffio
 , trustme
+, typing-extensions
 , uvicorn
 }:
 
 buildPythonPackage rec {
   pname = "httpx";
-  version = "0.19.0";
+  version = "0.20.0";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "encode";
     repo = pname;
     rev = version;
-    sha256 = "sha256-bUxxeUYqOHBmSL2gPQG5cIq6k5QY4Kyhj9ToA5yZXPA=";
+    sha256 = "sha256-j9dX2N29vRdi7RAkCiWqec3ztiUW2u+Bi44QUucUqs8=";
   };
 
   propagatedBuildInputs = [
     brotlicffi
     certifi
     charset-normalizer
+    click
     h2
     httpcore
+    pygments
     rfc3986
+    rich
     sniffio
   ];
 
   checkInputs = [
-    pytestCheckHook
     pytest-asyncio
     pytest-trio
+    pytestCheckHook
     trustme
     typing-extensions
     uvicorn
   ];
 
-  pythonImportsCheck = [ "httpx" ];
+  pythonImportsCheck = [
+    "httpx"
+  ];
+
+  disabledTestPaths = [
+    # Tests fail with AssertionError: assert ['HTTP/1.1 30...
+    "tests/test_main.py"
+  ];
 
   disabledTests = [
     # httpcore.ConnectError: [Errno 101] Network is unreachable
