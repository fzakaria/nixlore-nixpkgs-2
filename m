From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc1541: set doCheck instead of empty doInstallCheck
Date: Sat, 12 Dec 2026 23:53:05 +0000
Message-ID: <601604.patch.625e336038cc@nixpkgs.nixlore.dev>
In-Reply-To: <601604@nixpkgs.nixlore.dev>
References: <601604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601604/commits/625e336038cca0985a8cc5ef314ecfff10ea5327
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can also drop the custom checkPhase since stdenv
automatically detects the `make check`, which is an
alias of `make test`.

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Id34c555be78a0c3e5cbd08e7f2d154266a6a6964
---
 pkgs/by-name/cc/cc1541/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
index a7a4823c43fd..66877cc5b62c 100644
--- a/pkgs/by-name/cc/cc1541/package.nix
+++ b/pkgs/by-name/cc/cc1541/package.nix
@@ -25,15 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ asciidoc ];
 
-  doInstallCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-
-    make test
-
-    runHook postCheck
-  '';
+  doCheck = true;
 
   meta = {
     description = "Tool for creating Commodore 1541 Floppy disk images in D64, D71 or D81 format";
