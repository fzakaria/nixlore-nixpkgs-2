From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hikounomizu: build data in parallel
Date: Mon, 17 Oct 2022 10:49:16 +0000
Message-ID: <196397.patch.0eceb37a6c6f@nixpkgs.nixlore.dev>
In-Reply-To: <196397@nixpkgs.nixlore.dev>
References: <196397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196397/commits/0eceb37a6c6ff38ac9269056ebfd65f6d71d9333
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/hikounomizu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/hikounomizu/default.nix b/pkgs/games/hikounomizu/default.nix
index 6ba3ba96e4ac..f55b77516400 100644
--- a/pkgs/games/hikounomizu/default.nix
+++ b/pkgs/games/hikounomizu/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ];
 
   postBuild = ''
-    make data
+    make data -j$NIX_BUILD_CORES
   '';
 
   meta = with lib; {
