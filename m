From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neovim.tests: ensure the graph is pulled
Date: Fri, 01 Oct 2021 05:40:17 +0000
Message-ID: <140118.patch.be0c2ad81a0b@nixpkgs.nixlore.dev>
In-Reply-To: <140118@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118/commits/be0c2ad81a0b05a0908d777aed6d9f74803db1ef
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll change the plugin name to ensure the plugin is correctly pulled by
vim-plug config generation.

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/applications/editors/neovim/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 085fceac1108..bfffacb96cc5 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -87,7 +87,7 @@ rec {
   nvim_with_plug = neovim.override {
     extraName = "-with-plug";
     configure.plug.plugins = with pkgs.vimPlugins; [
-      base16-vim
+      (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
     ];
     configure.customRC = ''
       color base16-tomorrow-night
