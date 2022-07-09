From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.mongomock: disable on older Python releases
Date: Sat, 09 Jul 2022 01:21:42 +0000
Message-ID: <180800.patch.80e1334f3340@nixpkgs.nixlore.dev>
In-Reply-To: <180800@nixpkgs.nixlore.dev>
References: <180800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180800/commits/80e1334f334027f22475ae6a58c4ba58f20af160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- adjust inputs
---
 .../python-modules/mongomock/default.nix         | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
index 74c3eb285880..e3dc90ef8082 100644
--- a/pkgs/development/python-modules/mongomock/default.nix
+++ b/pkgs/development/python-modules/mongomock/default.nix
@@ -1,19 +1,23 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, packaging
 , pbr
-, sentinels
-, six
 , pytestCheckHook
+, pythonOlder
+, sentinels
 }:
 
 buildPythonPackage rec {
   pname = "mongomock";
   version = "4.1.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-8GzWKvuK4+9jujE0mr0iCmV+8N1PAkOilYfFIT+TG30=";
+    hash = "sha256-8GzWKvuK4+9jujE0mr0iCmV+8N1PAkOilYfFIT+TG30=";
   };
 
   nativeBuildInputs = [
@@ -21,15 +25,17 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    packaging
     sentinels
-    six
   ];
 
   checkInputs = [
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "mongomock" ];
+  pythonImportsCheck = [
+    "mongomock"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/mongomock/mongomock";
