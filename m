From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.ripe-atlas-cousteau: add changelog to meta
Date: Mon, 19 Dec 2022 09:14:34 +0000
Message-ID: <206825.patch.9c8472b021cb@nixpkgs.nixlore.dev>
In-Reply-To: <206825@nixpkgs.nixlore.dev>
References: <206825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206825/commits/9c8472b021cb2018a0790d2b98d557d217276531
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ripe-atlas-cousteau/default.nix              | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index 6d3c9d5e397d..730560a00821 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -1,24 +1,27 @@
 { lib
+, buildPythonPackage
+, fetchFromGitHub
+, jsonschema
+, pytestCheckHook
 , python-dateutil
 , python-socketio
-, requests
-, jsonschema
 , pythonOlder
-, pytestCheckHook
-, buildPythonPackage
-, fetchFromGitHub
+, requests
 }:
 
 buildPythonPackage rec {
   pname = "ripe-atlas-cousteau";
   version = "1.5.1";
+  format = "setuptools";
+
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "RIPE-NCC";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-EHZt9Po/1wDwDacXUCVGcuVSOwcIkPCT2JCKGchu8G4=";
+    hash = "sha256-EHZt9Po/1wDwDacXUCVGcuVSOwcIkPCT2JCKGchu8G4=";
   };
 
   postPatch = ''
@@ -44,6 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python client library for RIPE ATLAS API";
     homepage = "https://github.com/RIPE-NCC/ripe-atlas-cousteau";
+    changelog = "https://github.com/RIPE-NCC/ripe-atlas-cousteau/blob/v${version}/CHANGES.rst";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ raitobezarius ];
   };
