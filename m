From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.curtsies: disable on older Python releases
Date: Thu, 06 Oct 2022 23:49:21 +0000
Message-ID: <194835.patch.d855cc8a139a@nixpkgs.nixlore.dev>
In-Reply-To: <194835@nixpkgs.nixlore.dev>
References: <194835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194835/commits/d855cc8a139aa880fc9aa7bd73e6bcca536a34cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make backports-cached-property optional
---
 .../python-modules/curtsies/default.nix       | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
index f445cdd434ee..2c63de46fdcd 100644
--- a/pkgs/development/python-modules/curtsies/default.nix
+++ b/pkgs/development/python-modules/curtsies/default.nix
@@ -1,13 +1,13 @@
-{ stdenv
-, lib
+{ lib
+, stdenv
+, backports-cached-property
+, blessed
 , buildPythonPackage
+, cwcwidth
 , fetchPypi
-, pythonOlder
-, blessed
-, backports-cached-property
 , pyte
 , pytestCheckHook
-, cwcwidth
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -15,15 +15,18 @@ buildPythonPackage rec {
   version = "0.4.1";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-YtEPNJxVOEUwZVan8mY86WsJjYxbvEDa7Hpu7d4WIrA=";
   };
 
   propagatedBuildInputs = [
-    backports-cached-property
     blessed
     cwcwidth
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    backports-cached-property
   ];
 
   checkInputs = [
@@ -32,10 +35,10 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Curses-like terminal wrapper, with colored strings!";
     homepage = "https://github.com/bpython/curtsies";
     license = licenses.mit;
     maintainers = with maintainers; [ flokli ];
+    broken = stdenv.isDarwin;
   };
 }
