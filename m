From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.watchdog: 2.1.8 -> 2.1.9
Date: Mon, 13 Jun 2022 01:27:34 +0000
Message-ID: <177454.patch.7b9ea61082b2@nixpkgs.nixlore.dev>
In-Reply-To: <177454@nixpkgs.nixlore.dev>
References: <177454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177454/commits/7b9ea61082b258b3d3fda61c6a82ee2b1b8bcf59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gorakhargosh/watchdog/releases/tag/v2.1.9
---
 pkgs/development/python-modules/watchdog/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index 177848497b81..d051cd286d4f 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "watchdog";
-  version = "2.1.8";
+  version = "2.1.9";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-bQMUkSaGSr0ycV1OkmfSdUzt4lppBSkBOZNWrTvF7P8=";
+    sha256 = "43ce20ebb36a51f21fa376f76d1d4692452b2527ccd601950d69ed36b9e21609";
   };
 
   patches = lib.optionals (stdenv.isDarwin && !stdenv.isAarch64) [
@@ -43,10 +43,7 @@ buildPythonPackage rec {
       --replace "--cov-report=term-missing" ""
   '';
 
-  disabledTests = [
-    # probably failing because of an encoding related issue
-    "test_create_wrong_encoding"
-  ] ++ lib.optionals (stdenv.isDarwin && !stdenv.isAarch64) [
+  disabledTests = lib.optionals (stdenv.isDarwin && !stdenv.isAarch64) [
     "test_delete"
   ];
 
