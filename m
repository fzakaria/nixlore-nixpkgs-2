From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.flit-core: inherit meta from flit, too
Date: Fri, 30 Jun 2023 16:07:23 +0000
Message-ID: <240752.patch.232335913d6c@nixpkgs.nixlore.dev>
In-Reply-To: <240752@nixpkgs.nixlore.dev>
References: <240752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240752/commits/232335913d6c70c64e37519e0fd99dc07c4fa60e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flit-core/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
index d0b83d30ea27..ba3e3f866acc 100644
--- a/pkgs/development/python-modules/flit-core/default.nix
+++ b/pkgs/development/python-modules/flit-core/default.nix
@@ -1,10 +1,9 @@
-{ lib
-, buildPythonPackage
+{ buildPythonPackage
 , callPackage
 , flit
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "flit-core";
   inherit (flit) version;
   format = "pyproject";
@@ -33,10 +32,8 @@ buildPythonPackage rec {
     pytest = callPackage ./tests.nix { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Distribution-building parts of Flit. See flit package for more information";
-    homepage = "https://github.com/pypa/flit";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fridh SuperSandro2000 ];
+    inherit (flit.meta) homepage changelog license maintainers;
   };
 }
