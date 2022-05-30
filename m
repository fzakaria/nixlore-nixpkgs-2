From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ua-parser: remove unused pyyaml, add pythonImportsCheck
Date: Mon, 30 May 2022 03:13:40 +0000
Message-ID: <175397.patch.6cb363c75586@nixpkgs.nixlore.dev>
In-Reply-To: <175397@nixpkgs.nixlore.dev>
References: <175397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175397/commits/6cb363c75586527786eaea1d6e02f66d0e0341f2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ua-parser/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
index e88076389734..d2fc2461a446 100644
--- a/pkgs/development/python-modules/ua-parser/default.nix
+++ b/pkgs/development/python-modules/ua-parser/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pyyaml }:
+{ lib, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   pname = "ua-parser";
@@ -9,10 +9,15 @@ buildPythonPackage rec {
     sha256 = "0csh307zfz666kkk5idrw3crj1x8q8vsqgwqil0r1n1hs4p7ica7";
   };
 
-  propagatedBuildInputs = [ pyyaml ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pyyaml"' ""
+  '';
 
   doCheck = false; # requires files from uap-core
 
+  pythonImportsCheck = [ "ua_parser" ];
+
   meta = with lib; {
     description = "A python implementation of the UA Parser";
     homepage = "https://github.com/ua-parser/uap-python";
