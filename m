From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.keystoneauth1: 4.5.0 -> 4.6.0
Date: Wed, 25 May 2022 07:21:27 +0000
Message-ID: <174433.patch.43f4c002908b@nixpkgs.nixlore.dev>
In-Reply-To: <174433@nixpkgs.nixlore.dev>
References: <174433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174433/commits/43f4c002908be0fcbd701c22fc14d3063d8e3f28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keystoneauth1/default.nix         | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
index e4886e08c2d6..75b7552b8b83 100644
--- a/pkgs/development/python-modules/keystoneauth1/default.nix
+++ b/pkgs/development/python-modules/keystoneauth1/default.nix
@@ -11,6 +11,7 @@
 , oslo-utils
 , pbr
 , pycodestyle
+, pythonOlder
 , pyyaml
 , requests
 , requests-kerberos
@@ -24,11 +25,14 @@
 
 buildPythonPackage rec {
   pname = "keystoneauth1";
-  version = "4.5.0";
+  version = "4.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-SbNIiWakPusCAOpRG5l+ZAPCXVY6mExjMOgqDr/EVAw=";
+    hash = "sha256-Bm8a3diRFM1qG5yzVVyOqn0BNnPuEDS9/lBgaIBKngU=";
   };
 
   postPatch = ''
@@ -66,7 +70,9 @@ buildPythonPackage rec {
     stestr run
   '';
 
-  pythonImportsCheck = [ "keystoneauth1" ];
+  pythonImportsCheck = [
+    "keystoneauth1"
+  ];
 
   meta = with lib; {
     description = "Authentication Library for OpenStack Identity";
