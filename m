From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.hatchling: 0.20.0 -> 0.20.1
Date: Wed, 23 Mar 2022 14:04:35 +0000
Message-ID: <165452.patch.455f910e03b3@nixpkgs.nixlore.dev>
In-Reply-To: <165452@nixpkgs.nixlore.dev>
References: <165452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165452/commits/455f910e03b35e32387a3781b1c4419e7c7537f1
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches to the PyPi source per the upstream maintainers request in
https://github.com/NixOS/nixpkgs/pull/163088#issuecomment-1060748447
---
 .../python-modules/hatchling/default.nix      | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 0b433083519b..09cbdead671a 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , pythonOlder
 
 # runtime
@@ -21,23 +21,17 @@
 
 let
   pname = "hatchling";
-  version = "0.20.0";
+  version = "0.20.1";
 in
 buildPythonPackage {
   inherit pname version;
   format = "pyproject";
 
-  src = fetchFromGitHub {
-    owner = "ofek";
-    repo = "hatch";
-    rev = "${pname}-v${version}";
-    hash = "sha256-Sm3utqkuofVDn815HPj501KEuypnaYKm06ehsu+m3i4=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-l1VRce5H3CSAwZBeuxRyy7bNpOM6zX5s2L1/DXPo/Bg=";
   };
 
-  prePatch = ''
-    cd backend
-  '';
-
   # listed in backend/src/hatchling/ouroboros.py
   propagatedBuildInputs = [
     editables
@@ -51,6 +45,7 @@ buildPythonPackage {
 
   pythonImportsCheck = [
     "hatchling"
+    "hatchling.build"
   ];
 
   # tries to fetch packages from the internet
@@ -79,6 +74,6 @@ buildPythonPackage {
     description = "Modern, extensible Python build backend";
     homepage = "https://ofek.dev/hatch/latest/";
     license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = with maintainers; [ hexa ofek ];
   };
 }
