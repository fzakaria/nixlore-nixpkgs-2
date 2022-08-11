From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.asgi-csrf: enable more tests
Date: Thu, 11 Aug 2022 10:48:52 +0000
Message-ID: <186082.patch.051f9b53a9b1@nixpkgs.nixlore.dev>
In-Reply-To: <186082@nixpkgs.nixlore.dev>
References: <186082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186082/commits/051f9b53a9b1ab05f16383ad0bf70c0d81cb9696
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asgi-csrf/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asgi-csrf/default.nix b/pkgs/development/python-modules/asgi-csrf/default.nix
index a11d1c703044..abb5ab373881 100644
--- a/pkgs/development/python-modules/asgi-csrf/default.nix
+++ b/pkgs/development/python-modules/asgi-csrf/default.nix
@@ -8,6 +8,7 @@
 , starlette
 , httpx
 , pytest-asyncio
+, asgi-lifespan
 }:
 
 buildPythonPackage rec {
@@ -29,13 +30,18 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    asgi-lifespan
     httpx
     pytest-asyncio
     pytestCheckHook
     starlette
   ];
 
-  doCheck = false; # asgi-lifespan missing
+  disabledTests = [
+    # Require network
+    "test_multipart"
+    "test_multipart_failure_wrong_token"
+  ];
 
   pythonImportsCheck = [ "asgi_csrf" ];
 
