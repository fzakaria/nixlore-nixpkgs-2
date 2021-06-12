From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauerbraten: set mainProgram to sauerbraten_client
Date: Sat, 12 Jun 2021 21:16:53 +0000
Message-ID: <126705.patch.e0b13fe95b22@nixpkgs.nixlore.dev>
In-Reply-To: <126705@nixpkgs.nixlore.dev>
References: <126705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126705/commits/e0b13fe95b22dcf97b048ac1775ad06ef1cfad51
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that nix run nixpkgs#sauerbraten starts the game
---
 pkgs/games/sauerbraten/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
index 2d5f3d9a3c71..1e43674d2a4a 100644
--- a/pkgs/games/sauerbraten/default.nix
+++ b/pkgs/games/sauerbraten/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A free multiplayer & singleplayer first person shooter, the successor of the Cube FPS";
     maintainers = with maintainers; [ raskin ajs124 ];
+    mainProgram = "sauerbraten_client";
     hydraPlatforms =
       # raskin: tested amd64-linux;
       # not setting platforms because it is 0.5+ GiB of game data
