From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wip
Date: Tue, 26 Apr 2022 22:54:49 +0000
Message-ID: <170533.patch.02493a64866f@nixpkgs.nixlore.dev>
In-Reply-To: <170533@nixpkgs.nixlore.dev>
References: <170533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170533/commits/02493a64866f24a8fdfa2ccf2ebd73af744fb6b7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 3163041dabfe..0011867e3746 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -13,10 +13,18 @@ let
   plugins = with vimPlugins; [
     {
       plugin = vim-obsession;
+      type = "viml";
       config = ''
         map <Leader>$ <Cmd>Obsession<CR>
       '';
     }
+    {
+      plugin = trouble-nvim;
+      type = "lua";
+      config = ''
+        --placeholder config
+      '';
+    }
   ];
 
   nvimConfNix = makeNeovimConfig {
