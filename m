From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.moderngl-window: mark as broken for Pillow > 10
Date: Fri, 18 Aug 2023 18:25:16 +0000
Message-ID: <250004.patch.81604694bd98@nixpkgs.nixlore.dev>
In-Reply-To: <250004@nixpkgs.nixlore.dev>
References: <250004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250004/commits/81604694bd98d9623145653eb7b94e77c8826d95
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moderngl_window/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
index a304e7027047..31d76131c2ba 100644
--- a/pkgs/development/python-modules/moderngl_window/default.nix
+++ b/pkgs/development/python-modules/moderngl_window/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , glfw
@@ -13,7 +14,6 @@
 , pyside2
 , pythonOlder
 , scipy
-, stdenv
 , trimesh
 }:
 
@@ -75,6 +75,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ c0deaddict ];
     platforms = platforms.mesaPlatforms;
-    broken = stdenv.isDarwin; # darwin build breaks
+    broken = versionAtLeast pillow.version "2" || stdenv.isDarwin;
   };
 }
