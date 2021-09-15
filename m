From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beautifulsoup4: remove lxml dependency on Darwin
Date: Wed, 15 Sep 2021 21:09:48 +0000
Message-ID: <138059.patch.cf9d6eed6f02@nixpkgs.nixlore.dev>
In-Reply-To: <138059@nixpkgs.nixlore.dev>
References: <138059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138059/commits/cf9d6eed6f02d18e0756bfd83281df40057b696e
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems lxml is misbehaving on Darwin which leads to bs4 tests failing

Fixes #137678
---
 pkgs/development/python-modules/beautifulsoup4/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 0d6b534b4aa0..e7ea0884602f 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , html5lib
@@ -21,8 +22,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     html5lib
-    lxml
     soupsieve
+    # lxml causes bs4 tests to fail on Darwin, see https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-920370656
+  ] ++ lib.optional (!stdenv.isDarwin) [
+    lxml
   ];
 
   checkInputs = [
