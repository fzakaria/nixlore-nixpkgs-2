From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Move hook
Date: Sat, 18 Feb 2023 08:42:27 +0000
Message-ID: <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
In-Reply-To: <216926@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926/commits/c7e4b3c969294405ebbeaf1f44d902c3c42da0da
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ploticus/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index 4dc35a1f5421..ac5855304f4a 100644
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
