From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.m2crypto: add format
Date: Fri, 18 Aug 2023 20:22:28 +0000
Message-ID: <250027.patch.7585ef14b6be@nixpkgs.nixlore.dev>
In-Reply-To: <250027@nixpkgs.nixlore.dev>
References: <250027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250027/commits/7585ef14b6becd44b3d73901d5d25ab1514809d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/m2crypto/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index e1e3cfeefda7..fb677db5fcd6 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -1,17 +1,20 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , fetchpatch
-, swig2
+, fetchPypi
 , openssl
-, typing
 , parameterized
+, pythonOlder
+, swig2
+, typing
 }:
 
-
 buildPythonPackage rec {
   pname = "m2crypto";
   version = "0.38.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "M2Crypto";
