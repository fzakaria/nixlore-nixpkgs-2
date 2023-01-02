From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aiortm: 0.3.1 -> 0.4.0
Date: Mon, 02 Jan 2023 10:11:39 +0000
Message-ID: <208728.patch.0e13b48dcf19@nixpkgs.nixlore.dev>
In-Reply-To: <208728@nixpkgs.nixlore.dev>
References: <208728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208728/commits/0e13b48dcf19e05a45c8675e9aac2d533f864b09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MartinHjelmare/aiortm/blob/v0.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiortm/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiortm/default.nix b/pkgs/development/python-modules/aiortm/default.nix
index b8750de3ea80..a305061984ae 100644
--- a/pkgs/development/python-modules/aiortm/default.nix
+++ b/pkgs/development/python-modules/aiortm/default.nix
@@ -1,8 +1,10 @@
-<{ lib
+{ lib
 , aiohttp
+, aioresponses
 , buildPythonPackage
 , click
 , fetchFromGitHub
+, pydantic
 , poetry-core
 , pytestCheckHook
 , pythonOlder
@@ -11,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aiortm";
-  version = "0.3.1";
+  version = "0.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -20,7 +22,7 @@ buildPythonPackage rec {
     owner = "MartinHjelmare";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-DTFynPFf0NUBieXDiMKhCNwBqx3s/xzggNmnz/IKjbU=";
+    hash = "sha256-cdCKcwpQ+u3CkMiPfMf6DnH2SYc7ab8q5W72aEEnNx4=";
   };
 
   nativeBuildInputs = [
@@ -30,10 +32,12 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     click
+    pydantic
     yarl
   ];
 
   checkInputs = [
+    aioresponses
     pytestCheckHook
   ];
 
