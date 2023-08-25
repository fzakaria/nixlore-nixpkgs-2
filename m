From: "Hans Baier" <hansfbaier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] apply review notes by Fabian Affolter
Date: Fri, 25 Aug 2023 09:00:09 +0000
Message-ID: <251333.patch.7053e334d26a@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333/commits/7053e334d26a4791e1eac73eec835819996232b2
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/fasm/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
index 9c49a2f45e567..bdf7a3dc2ad75 100644
--- a/pkgs/development/python-modules/fasm/default.nix
+++ b/pkgs/development/python-modules/fasm/default.nix
@@ -1,8 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
 
 buildPythonPackage rec {
   pname = "fasm";
   version = "0.0.2.post100";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -11,7 +17,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/chipsalliance/fasm/";
-    description = "FPGA Assembly (FASM) Parser and Generator ";
+    description = "FPGA Assembly (FASM) Parser and Generator";
     license = licenses.asl20;
     maintainers = with maintainers; [ hansfbaier ];
   };
