From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sv-ttk: disable on unsupported Python releases
Date: Sat, 03 Jun 2023 17:28:46 +0000
Message-ID: <235803.patch.2ca1c7cd5434@nixpkgs.nixlore.dev>
In-Reply-To: <235803@nixpkgs.nixlore.dev>
References: <235803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235803/commits/2ca1c7cd54346c21cca295153467cf72ddc2d278
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adjust changelog entry
---
 pkgs/development/python-modules/sv-ttk/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sv-ttk/default.nix b/pkgs/development/python-modules/sv-ttk/default.nix
index d1ad6e9699d1..3032761032e2 100644
--- a/pkgs/development/python-modules/sv-ttk/default.nix
+++ b/pkgs/development/python-modules/sv-ttk/default.nix
@@ -1,12 +1,16 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 }:
+
 buildPythonPackage rec {
   pname = "sv-ttk";
   version = "2.4.5";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit version;
     pname = "sv_ttk";
@@ -15,12 +19,15 @@ buildPythonPackage rec {
 
   # No tests available
   doCheck = false;
-  pythonImportsCheck = [ "sv_ttk" ];
+
+  pythonImportsCheck = [
+    "sv_ttk"
+  ];
 
   meta = with lib; {
     description = "A gorgeous theme for Tkinter/ttk, based on the Sun Valley visual style";
     homepage = "https://github.com/rdbende/Sun-Valley-ttk-theme";
-    changelog = "https://github.com/rdbende/Sun-Valley-ttk-theme/releases";
+    changelog = "https://github.com/rdbende/Sun-Valley-ttk-theme/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ AngryAnt ];
   };
