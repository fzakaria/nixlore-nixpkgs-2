From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.moderngl-window: disable on unsupported Python releases
Date: Fri, 18 Aug 2023 18:25:14 +0000
Message-ID: <250004.patch.b140d4c30cb7@nixpkgs.nixlore.dev>
In-Reply-To: <250004@nixpkgs.nixlore.dev>
References: <250004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250004/commits/b140d4c30cb77ef52caea03abfe283351d1c73bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 .../python-modules/moderngl_window/default.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
index 2ff609058a9e..b83f91671a74 100644
--- a/pkgs/development/python-modules/moderngl_window/default.nix
+++ b/pkgs/development/python-modules/moderngl_window/default.nix
@@ -14,6 +14,9 @@
 buildPythonPackage rec {
   pname = "moderngl-window";
   version = "2.4.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "moderngl";
@@ -24,12 +27,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy moderngl pyglet pillow pyrr glcontext ];
 
-  disabled = !isPy3k;
-
   # Tests need a display to run.
   doCheck = false;
 
-  pythonImportsCheck = [ "moderngl_window" ];
+  pythonImportsCheck = [
+    "moderngl_window"
+  ];
 
   meta = with lib; {
     description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
