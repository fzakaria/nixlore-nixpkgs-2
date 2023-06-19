From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.clipboard-image-nvim: fix for neovim 9.0
Date: Mon, 19 Jun 2023 19:09:08 +0000
Message-ID: <238632.patch.60a29d1d67e7@nixpkgs.nixlore.dev>
In-Reply-To: <238632@nixpkgs.nixlore.dev>
References: <238632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238632/commits/60a29d1d67e74b16e70d3ba76c18c48b25f5fc76
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 602d635d2310..fd27e0d08922 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -168,6 +168,12 @@ self: super: {
     '';
   });
 
+  clipboard-image-nvim = super.clipboard-image-nvim.overrideAttrs (old: {
+    postPatch = ''
+      sed -i -e 's/require "health"/vim.health/' lua/clipboard-image/health.lua
+    '';
+  });
+
   cmp-clippy = super.cmp-clippy.overrideAttrs (old: {
     dependencies = with self; [ nvim-cmp plenary-nvim ];
   });
