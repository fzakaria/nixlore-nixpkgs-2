From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] squash! neovim: Add vim-addon-nix to show broken build
Date: Tue, 11 Jan 2022 13:52:34 +0000
Message-ID: <154560.patch.b90e8df7f3c5@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560/commits/b90e8df7f3c5c9ad72a15817bb3f34fcda719606
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 6a4d23570366..34c3536224a2 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -151,7 +151,22 @@ rec {
   # plugin is not registered.
   test_nvim_with_remote_plugin = neovim.override {
     extraName = "-pathogen-remote";
-    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim vim-addon-nix ];
+    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim ];
+  };
+
+  test_nvim_with_remote_plugin_non_pathogen = neovim.override {
+    extraName = "-nonpathogen-remote";
+    configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
+  };
+
+  test_nvim_with_nix_plugin = neovim.override {
+    extraName = "-nix-pathogen-remote";
+    configure.pathogen.pluginNames = with vimPlugins; [ vim-addon-nix ];
+  };
+
+  test_nvim_with_nix_plugin_non_pathogen = neovim.override {
+    extraName = "-nix-nonpathogen-remote";
+    configure.packages.foo.start = with vimPlugins; [ vim-addon-nix ];
   };
 
   # only neovim makes use of `requiredPlugins`, test this here
@@ -171,4 +186,5 @@ rec {
     export HOME=$TMPDIR
     ${nvimWithLuaPackages}/bin/nvim -i NONE --noplugin -es
   '';
+
 })
