From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Move hook
Date: Sat, 18 Feb 2023 21:49:47 +0000
Message-ID: <217012.patch.1a575b856ac8@nixpkgs.nixlore.dev>
In-Reply-To: <217012@nixpkgs.nixlore.dev>
References: <217012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217012/commits/1a575b856ac86a8bb6cd46f13b925c39342355f0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7e4b3c969294405ebbeaf1f44d902c3c42da0da)
---
 pkgs/tools/graphics/ploticus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index db12bad2320b..7735f2a5f492 100644
--- a/pkgs/tools/graphics/ploticus/default.nix
+++ b/pkgs/tools/graphics/ploticus/default.nix
@@ -32,10 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-gd-package.patch
   ];
 
-  postPatch = ''
-    substituteInPlace src/pl.h --subst-var out
-  '';
-
   buildInputs = [
     zlib
     libX11
@@ -47,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "format" ];
 
+  postPatch = ''
+    substituteInPlace src/pl.h --subst-var out
+  '';
+
   preBuild = ''
     cd src
   '';
