From: "Ofek Lev" <ofekmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fix
Date: Wed, 18 May 2022 02:51:00 +0000
Message-ID: <173450.patch.6d10e7204571@nixpkgs.nixlore.dev>
In-Reply-To: <173450@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450/commits/6d10e7204571b51336d96da0f306dbcf5c6acbc7
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatchling/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 8285fbabef05..3890be2a0905 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -9,12 +9,13 @@
 , packaging
 , pathspec
 , pluggy
-, tomli
+, tomli # < 3.11
 
 # tests
 , build
 , python
 , requests
+, tomli
 , virtualenv
 }:
 
@@ -37,9 +38,10 @@ buildPythonPackage {
     packaging
     pathspec
     pluggy
-    tomli
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
   ];
 
   pythonImportsCheck = [
@@ -55,6 +57,7 @@ buildPythonPackage {
     build
     packaging
     requests
+    tomli
     virtualenv
   ];
 
