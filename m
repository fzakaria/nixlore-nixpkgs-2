From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cataclysm-dda: drop unneeded compiler flags
Date: Thu, 02 Mar 2023 23:27:05 +0000
Message-ID: <219260.patch.dfe5705d4807@nixpkgs.nixlore.dev>
In-Reply-To: <219260@nixpkgs.nixlore.dev>
References: <219260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219260/commits/dfe5705d48078911610b38de05c46633e0468b78
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/stable.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index e24432a25bbf..a8de04c1e35d 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -37,11 +37,6 @@ let
       "VERSION=${version}"
     ];
 
-    env.NIX_CFLAGS_COMPILE = toString [
-      # Needed with GCC 12
-      "-Wno-error=array-bounds"
-    ];
-
     meta = common.meta // {
       maintainers = with lib.maintainers;
         common.meta.maintainers ++ [ skeidel ];
