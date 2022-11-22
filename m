From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpaste: 1.5 -> 1.6
Date: Tue, 22 Nov 2022 05:10:52 +0000
Message-ID: <202303.patch.e28ee8bb32b2@nixpkgs.nixlore.dev>
In-Reply-To: <202303@nixpkgs.nixlore.dev>
References: <202303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202303/commits/e28ee8bb32b2407053d63cefc495ce7d1bab81bc
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch is now included in new upstream release

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/text/xpaste/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
index 4c3bb82b7161..88666fd25adc 100644
--- a/pkgs/tools/text/xpaste/default.nix
+++ b/pkgs/tools/text/xpaste/default.nix
@@ -1,34 +1,24 @@
 { lib
 , fetchFromGitHub
 , python3Packages
-, fetchpatch
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "xpaste";
-  version = "1.5";
+  version = "1.6";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ossobv";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Z9YxhVP+FUvWET91ob4SPSW+XX7/wzlgPr53vO517L4=";
+    hash = "sha256-eVnoLG+06UTOkvGhzL/XS4JBrEwbXYZ1fuNTIW7YAfE=";
   };
 
   propagatedBuildInputs = with python3Packages; [
     xlib
   ];
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/ossobv/xpaste/pull/6
-      name = "fix-function-call-after-wayland-update.patch";
-      url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
-      hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
-    })
-  ];
-
   # no tests, no python module to import, no version output to check
   doCheck = false;
 
