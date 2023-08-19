From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] etlegacy: remove `mainprogram` attribute
Date: Sat, 19 Aug 2023 20:37:03 +0000
Message-ID: <250249.patch.3c9d06797bfd@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/3c9d06797bfd1a19c4d52bab2808223d63d130b0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index d13ac5d52613..0ae4bb93c2f8 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -51,10 +51,6 @@
       echo "${version}"
     fi
   '';
-  mainProgram =
-    if stdenv.hostPlatform.system == "i686-linux"
-    then "etl.i386"
-    else "etl.x86_64";
 in
   stdenv.mkDerivation {
     pname = "etlegacy";
@@ -125,7 +121,7 @@ in
       homepage = "https://etlegacy.com";
       platforms = ["i686-linux" "x86_64-linux"];
       license = [licenses.gpl3 licenses.cc-by-nc-sa-30];
-      inherit mainProgram;
+      mainProgram = "etl";
       maintainers = with maintainers; [ashleyghooper drupol];
     };
   }
