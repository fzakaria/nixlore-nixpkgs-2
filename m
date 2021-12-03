From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seahub: fix webpack loader compatibility
Date: Fri, 03 Dec 2021 17:30:27 +0000
Message-ID: <148477.patch.34c6467a27f2@nixpkgs.nixlore.dev>
In-Reply-To: <148477@nixpkgs.nixlore.dev>
References: <148477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148477/commits/34c6467a27f26250ffa58f02d45d9ea7adf0eee9
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

django-webpack-loader is currently in version 1.4.1, but seahub 8.x.x
requires version 0.7.0.
---
 pkgs/development/python-modules/seahub/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
index 81728dfe7864..6cf34bc5d948 100644
--- a/pkgs/development/python-modules/seahub/default.nix
+++ b/pkgs/development/python-modules/seahub/default.nix
@@ -1,5 +1,15 @@
-{ lib, fetchFromGitHub, python3Packages, makeWrapper }:
+{ lib, fetchFromGitHub, python3Packages, makeWrapper, django-webpack-loader }:
 
+let
+  # Seahub 8.x.x does not support django-webpack-loader >=1.x.x
+  django-webpack-loader' = django-webpack-loader.overridePythonAttrs (old: rec {
+    version = "0.7.0";
+    src = old.src.override {
+      inherit version;
+      sha256 = "0izl6bibhz3v538ad5hl13lfr6kvprf62rcl77wq2i5538h8hg3s";
+    };
+  });
+in
 python3Packages.buildPythonPackage rec {
   pname = "seahub";
   version = "8.0.7";
@@ -20,7 +30,7 @@ python3Packages.buildPythonPackage rec {
     django
     future
     django-statici18n
-    django-webpack-loader
+    django-webpack-loader'
     django-simple-captcha
     django-picklefield
     django-formtools
