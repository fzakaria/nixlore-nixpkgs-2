From: "Colin Heffernan" <colinpheffernan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Remove useless code from test
Date: Sun, 18 Sep 2022 03:30:13 +0000
Message-ID: <191733.patch.ae4740aefcf0@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733/commits/ae4740aefcf09b65600b5a5f7cf43a8bacba0b80
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 46101a56f61e..1f55caaa4b83 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -7,11 +7,10 @@
 , pkgs
 }:
 let
-  inherit (vimUtils) buildVimPluginFrom2Nix packDir;
+  inherit (vimUtils) buildVimPluginFrom2Nix;
   inherit (neovimUtils) makeNeovimConfig;
 
   packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
-  packages.myVimPackage.opt = with vimPlugins; [ vim-fugitive ];
 
   plugins = with vimPlugins; [
     {
@@ -235,7 +234,6 @@ rec {
     configure.customRC = ''
       packadd base16-vim-unique-for-tests-please-dont-use-opt
       color base16-tomorrow-night
-      set background=dark
     '';
   };
 
