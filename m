From: "The Hedgehog" <me@thehedgehog.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add overrides for vimPlugins.mason-tool-install-nvim and vimPlugins.mason-lspconfig-nvim
Date: Wed, 27 Jul 2022 16:26:06 +0000
Message-ID: <183115.patch.bc7d5cea0aa5@nixpkgs.nixlore.dev>
In-Reply-To: <183115@nixpkgs.nixlore.dev>
References: <183115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183115/commits/bc7d5cea0aa5e24c097d301630a105b8938ee9ed
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e94ac82659d7..8d5f6bcd27d3 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -598,6 +598,14 @@ self: super: {
     '';
   });
 
+  mason-lspconfig-nvim = super.mason-lspconfig-nvim.overrideAttrs (old: {
+    dependencies = with self; [ mason-nvim nvim-lspconfig ];
+  });
+
+  mason-tool-installer-nvim = super.mason-tool-installer-nvim.overrideAttrs (old: {
+    dependencies = with self; [ mason-nvim ];
+  });
+
   meson = buildVimPluginFrom2Nix {
     inherit (meson) pname version src;
     preInstall = "cd data/syntax-highlighting/vim";
