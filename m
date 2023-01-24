From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: set PRINT_MODE:STANDARD on macOS
Date: Tue, 24 Jan 2023 13:03:51 +0000
Message-ID: <212423.patch.ac0d4f035f75@nixpkgs.nixlore.dev>
In-Reply-To: <212423@nixpkgs.nixlore.dev>
References: <212423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212423/commits/ac0d4f035f756f8da7ba65b3292c6799bcbdadc1
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/204851
---
 pkgs/games/dwarf-fortress/wrapper/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
index 89f980f8d5bc..a4433821d20d 100644
--- a/pkgs/games/dwarf-fortress/wrapper/default.nix
+++ b/pkgs/games/dwarf-fortress/wrapper/default.nix
@@ -56,7 +56,11 @@ let
 
   settings_ = lib.recursiveUpdate {
     init = {
-      PRINT_MODE = if enableTextMode then "TEXT" else if enableTWBT then "TWBT" else null;
+      PRINT_MODE =
+        if enableTextMode then "TEXT"
+        else if enableTWBT then "TWBT"
+        else if stdenv.hostPlatform.isDarwin then "STANDARD" # https://www.bay12games.com/dwarves/mantisbt/view.php?id=11680
+        else null;
       INTRO = enableIntro;
       TRUETYPE = enableTruetype;
       FPS = enableFPS;
