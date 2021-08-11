From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: fix meta.mainProgram
Date: Wed, 11 Aug 2021 22:49:05 +0000
Message-ID: <133555.patch.227bdc0dff33@nixpkgs.nixlore.dev>
In-Reply-To: <133555@nixpkgs.nixlore.dev>
References: <133555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133555/commits/227bdc0dff3374e794100503187376e01f48d9a9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was trying to start neovide-unstable
---
 pkgs/applications/editors/neovim/neovide/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
index 55f75777bee5..9ea7f6a29e4a 100644
--- a/pkgs/applications/editors/neovim/neovide/default.nix
+++ b/pkgs/applications/editors/neovim/neovide/default.nix
@@ -105,5 +105,6 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ ck3d ];
     platforms = platforms.linux;
+    mainProgram = "neovide";
   };
 }
