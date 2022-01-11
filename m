From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] squash! neovim: Add vim-addon-nix to show broken build
Date: Tue, 11 Jan 2022 13:52:36 +0000
Message-ID: <154560.patch.f667e8d925c1@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560/commits/f667e8d925c1026ba93b21f93b2379e4cd4338c4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index ba132ac8c014..b7021f73d49c 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -150,18 +150,8 @@ rec {
   # and do `:call deoplete#enable()`. It will print an error if the remote
   # plugin is not registered.
   test_nvim_with_remote_plugin = neovim.override {
-    extraName = "-pathogen-remote";
-    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim ];
-  };
-
-  test_nvim_with_remote_plugin_non_pathogen = neovim.override {
-    extraName = "-nonpathogen-remote";
-    configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
-  };
-
-  test_nvim_with_nix_plugin_non_pathogen = neovim.override {
-    extraName = "-nix-nonpathogen-remote";
-    configure.packages.foo.start = with vimPlugins; [ vim-addon-nix ];
+    extraName = "-remote";
+    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim vim-addon-nix ];
   };
 
   # only neovim makes use of `requiredPlugins`, test this here
