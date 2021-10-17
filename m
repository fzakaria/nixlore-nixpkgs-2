From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] python3Packages.httpx-socks: patch certificate for tests
Date: Sun, 17 Oct 2021 11:01:11 +0000
Message-ID: <141974.patch.2c816b9e1c3a@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/2c816b9e1c3ab7ddc98e328a60021240af8b6d60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-socks/default.nix       | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 76b4cc40af66..886e41febce2 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , curio
 , fetchFromGitHub
+, fetchpatch
 , flask
 , httpcore
 , httpx
@@ -19,6 +20,8 @@
 buildPythonPackage rec {
   pname = "httpx-socks";
   version = "0.5.1";
+  format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
@@ -46,7 +49,18 @@ buildPythonPackage rec {
     yarl
   ];
 
-  pythonImportsCheck = [ "httpx_socks" ];
+  patches = [
+    # Certificate for tests was expired
+    (fetchpatch {
+      name = "certificate.patch";
+      url = "https://github.com/romis2012/httpx-socks/commit/e12a0522ae667adf93483654206d4c09c3ae48ee.patch";
+      sha256 = "1mqykbii0r3by75bd2grppajyd4cbyhc6vp65fh0cgyp1x2gf00c";
+    })
+  ];
+
+  pythonImportsCheck = [
+    "httpx_socks"
+  ];
 
   meta = with lib; {
     description = "Proxy (HTTP, SOCKS) transports for httpx";
