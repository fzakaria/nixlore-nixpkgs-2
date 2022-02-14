From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.aiohttp-apispec: enable tests
Date: Mon, 14 Feb 2022 12:07:09 +0000
Message-ID: <159978.patch.3bbd6325b21a@nixpkgs.nixlore.dev>
In-Reply-To: <159978@nixpkgs.nixlore.dev>
References: <159978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159978/commits/3bbd6325b21ac33fa2c93ea31eef6b1f1ffed792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-apispec/default.nix         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index b0184c294c27..ffd8e698c58e 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -7,6 +7,8 @@
 , fetchPypi
 , jinja2
 , packaging
+, pytest-aiohttp
+, pytestCheckHook
 , pythonOlder
 , webargs
 }:
@@ -33,6 +35,11 @@ buildPythonPackage rec {
     webargs
   ];
 
+  checkInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "jinja2<3.0" "jinja2"
@@ -42,9 +49,6 @@ buildPythonPackage rec {
     "aiohttp_apispec"
   ];
 
-  # Requires pytest-sanic, currently broken in nixpkgs
-  doCheck = false;
-
   meta = with lib; {
     description = "Build and document REST APIs with aiohttp and apispec";
     homepage = "https://github.com/maximdanilchenko/aiohttp-apispec/";
