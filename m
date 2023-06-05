From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chessdb: drop TK_LIBRARY
Date: Mon, 05 Jun 2023 13:19:18 +0000
Message-ID: <236086.patch.bdd343ece720@nixpkgs.nixlore.dev>
In-Reply-To: <236086@nixpkgs.nixlore.dev>
References: <236086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236086/commits/bdd343ece720a653b61ba0efeb8435d802cb3de1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/chessdb/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/games/chessdb/default.nix b/pkgs/games/chessdb/default.nix
index 4b96662d84d7..db6214bdf096 100644
--- a/pkgs/games/chessdb/default.nix
+++ b/pkgs/games/chessdb/default.nix
@@ -20,10 +20,6 @@ stdenv.mkDerivation rec {
     "MANDIR=$(out)/man"
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/chessdb --set TK_LIBRARY "${tk}/lib/${tk.libPrefix}"
-  '';
-
   meta = {
     homepage = "https://chessdb.sourceforge.net/";
     description = "A free chess database";
