From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ghostscript: fix build
Date: Mon, 22 Jun 2020 09:42:39 +0000
Message-ID: <91277.patch.142683eed0f1@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277/commits/142683eed0f18fdb597a3cfa0cfce107bdeb7457
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack is no longer necessary, since multiple-outputs.sh has been
fixed to install docs in the right location.
---
 pkgs/misc/ghostscript/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index a10595591875..eca15faf1ad6 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -99,9 +99,6 @@ stdenv.mkDerivation rec {
 
     cp -r Resource "$out/share/ghostscript/${version}"
 
-    mkdir -p "$doc/share/doc/ghostscript"
-    mv "$doc/share/doc/${version}" "$doc/share/doc/ghostscript/"
-
     ln -s "${fonts}" "$out/share/ghostscript/fonts"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
     for file in $out/lib/*.dylib* ; do
