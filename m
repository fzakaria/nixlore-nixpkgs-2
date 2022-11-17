From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xpaste: fix issue with x11 pasting
Date: Thu, 17 Nov 2022 07:22:53 +0000
Message-ID: <201602.patch.dc7b29b7d9e2@nixpkgs.nixlore.dev>
In-Reply-To: <201602@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602/commits/dc7b29b7d9e2f3831ac1dace2f9379ce6b024986
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/text/xpaste/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
index c4d6fdbf98c3..9432d68f2140 100644
--- a/pkgs/tools/text/xpaste/default.nix
+++ b/pkgs/tools/text/xpaste/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , python3Packages
+, fetchpatch
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -19,7 +20,16 @@ python3Packages.buildPythonApplication rec {
     xlib
   ];
 
-  # no tests
+  patches = [
+  (fetchpatch {
+    # https://github.com/ossobv/xpaste/pull/6
+    name = "fix-function-call-after-wayland-update.patch";
+    url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
+    hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
+  })
+];
+
+  # no tests, no python module to import, no version output to check
   doCheck = false;
 
   meta = with lib; {
