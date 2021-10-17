From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.httpx-socks: 0.6.0 -> 0.7.0
Date: Sun, 17 Oct 2021 11:01:20 +0000
Message-ID: <141974.patch.c0e1e1e889cb@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/c0e1e1e889cbcbce503f821d075dda96471f00aa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-socks/default.nix     | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 737bff65df55..49b748e24c3b 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -3,23 +3,24 @@
 , buildPythonPackage
 , curio
 , fetchFromGitHub
-, fetchpatch
 , flask
 , httpcore
 , httpx
+, hypercorn
 , pytest-asyncio
 , pytest-trio
 , pytestCheckHook
 , python-socks
 , pythonOlder
 , sniffio
+, starlette
 , trio
 , yarl
 }:
 
 buildPythonPackage rec {
   pname = "httpx-socks";
-  version = "0.6.0";
+  version = "0.7.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -28,7 +29,7 @@ buildPythonPackage rec {
     owner = "romis2012";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-rzegOwOKFSj5FOfaGnOZVsDf/Q8iq4v+wOaASGR9DyI=";
+    sha256 = "sha256-sxloLK8Fqd4Rh2fO4xn8XBHJUGPHFV7A0ZA3/jgNe/U=";
   };
 
   propagatedBuildInputs = [
@@ -43,21 +44,14 @@ buildPythonPackage rec {
 
   checkInputs = [
     flask
+    hypercorn
     pytest-asyncio
     pytest-trio
     pytestCheckHook
+    starlette
     yarl
   ];
 
-  patches = [
-    # Certificate for tests was expired
-    (fetchpatch {
-      name = "certificate.patch";
-      url = "https://github.com/romis2012/httpx-socks/commit/e12a0522ae667adf93483654206d4c09c3ae48ee.patch";
-      sha256 = "1mqykbii0r3by75bd2grppajyd4cbyhc6vp65fh0cgyp1x2gf00c";
-    })
-  ];
-
   pythonImportsCheck = [
     "httpx_socks"
   ];
