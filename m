From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/editors/neovim/build-neovim-plugin.nix
Date: Sat, 18 Jun 2022 19:27:51 +0000
Message-ID: <178180.patch.b7cc44e848dc@nixpkgs.nixlore.dev>
In-Reply-To: <178180@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180/commits/b7cc44e848dcacc9107002309f7b94cca7e5f0b7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 pkgs/applications/editors/neovim/build-neovim-plugin.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 7e000b2b955f..9edafef8f516 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -7,9 +7,7 @@
 }:
 let
   # sanitizeDerivationName
-  normalizeName = name:
-    (lib.concatMapStrings (s: if lib.isList s then "-" else s))
-      ((builtins.split "[.]") name);
+  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
 in
 
 rec {
