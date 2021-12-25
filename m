From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kicad: KICAD_SPICE build option defaults to ON
Date: Sat, 25 Dec 2021 22:24:53 +0000
Message-ID: <152149.patch.e54357a7d28b@nixpkgs.nixlore.dev>
In-Reply-To: <152149@nixpkgs.nixlore.dev>
References: <152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149/commits/e54357a7d28ba3a69b0e13d5164815281bce0cc9
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and has apparently done so since it was added...
---
 pkgs/applications/science/electronics/kicad/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 78420bf1fae7..fdda40341eb1 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   ++ optionals (!withScripting) [
     "-DKICAD_SCRIPTING_WXPYTHON=OFF"
   ]
-  ++ optional (withNgspice) "-DKICAD_SPICE=ON"
+  ++ optional (!withNgspice) "-DKICAD_SPICE=OFF"
   ++ optional (!withOCC) "-DKICAD_USE_OCC=OFF"
   ++ optionals (withOCC) [
     "-DKICAD_USE_OCC=ON"
