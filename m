From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.authheaders: add format
Date: Fri, 28 Apr 2023 08:02:34 +0000
Message-ID: <228672.patch.b86d49493065@nixpkgs.nixlore.dev>
In-Reply-To: <228672@nixpkgs.nixlore.dev>
References: <228672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228672/commits/b86d49493065eb0ee9527d0139f929fe28034311
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/authheaders/default.nix    | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/authheaders/default.nix b/pkgs/development/python-modules/authheaders/default.nix
index 8d10a9891292..b70078d41678 100644
--- a/pkgs/development/python-modules/authheaders/default.nix
+++ b/pkgs/development/python-modules/authheaders/default.nix
@@ -1,17 +1,31 @@
-{ buildPythonPackage, fetchPypi, lib
-, authres, dnspython, dkimpy, publicsuffix2
+{ lib
+, buildPythonPackage
+, fetchPypi
+, authres
+, dnspython
+, dkimpy
+, publicsuffix2
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "authheaders";
   version = "0.15.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-kAzuiKYeZH74Tr38vO4BVDIHRNjsHX1ukmhC9EcoO98=";
   };
 
-  propagatedBuildInputs = [ authres dnspython dkimpy publicsuffix2 ];
+  propagatedBuildInputs = [
+    authres
+    dnspython
+    dkimpy
+    publicsuffix2
+  ];
 
   meta = with lib; {
     description = "Python library for the generation of email authentication headers";
