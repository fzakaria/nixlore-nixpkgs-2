From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Revert "Patch compute-sanitizer binary using addOpenGLRunpath"
Date: Wed, 05 Jan 2022 03:23:32 +0000
Message-ID: <153542.patch.2988169d6982@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/2988169d6982ce09ff5cb8cdd1866bc4060993f1
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 82aa57071a5106790fb08c0087189241693f456d.
---
 pkgs/development/compilers/cudatoolkit/common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index cda78076e17e..3a7e995bd533 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -214,9 +214,6 @@ stdenv.mkDerivation rec {
   # --force-rpath prevents changing RPATH (set above) to RUNPATH.
   postFixup = ''
     addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
-    ${lib.optionalString (lib.versionAtLeast version "11") ''
-      addOpenGLRunpath $out/bin/compute-sanitizer
-    ''}
   '';
 
   # cuda-gdb doesn't run correctly when not using sandboxing, so
