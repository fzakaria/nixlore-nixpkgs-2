From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] squash! neovim: Add vim-addon-nix to show broken build
Date: Tue, 11 Jan 2022 13:52:35 +0000
Message-ID: <154560.patch.726233c796fe@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560/commits/726233c796fea6e458fbbcc510b5fca17413b1d6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 34c3536224a2..ba132ac8c014 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -159,11 +159,6 @@ rec {
     configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
   };
 
-  test_nvim_with_nix_plugin = neovim.override {
-    extraName = "-nix-pathogen-remote";
-    configure.pathogen.pluginNames = with vimPlugins; [ vim-addon-nix ];
-  };
-
   test_nvim_with_nix_plugin_non_pathogen = neovim.override {
     extraName = "-nix-nonpathogen-remote";
     configure.packages.foo.start = with vimPlugins; [ vim-addon-nix ];
