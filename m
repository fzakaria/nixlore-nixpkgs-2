From: "Florian Beeres" <yuuki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.copilot-vim: set default g:copilot_node_command
Date: Wed, 29 Mar 2023 10:37:30 +0000
Message-ID: <223726.patch.9821e338d4ee@nixpkgs.nixlore.dev>
In-Reply-To: <223726@nixpkgs.nixlore.dev>
References: <223726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223726/commits/9821e338d4eeaadbbef77a6155b87af0e1e0b4bb
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copilot-vim requires NodeJS to function properly since the plugin
bundles JS files. You can set the path to the NodeJS that should be
used manually, in your configuration.

We can set the default value to a valid NodeJS binary, so in the general
case, users don't need to do anything for this plugin to work.

Users can still set g:copilot_node_command manually, if they want to.
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e6c70d60a0e7..e2c1a9dad5c1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -301,6 +301,14 @@ self: super: {
     dependencies = with self; [ completion-nvim nvim-treesitter ];
   });
 
+  copilot-vim = super.copilot-vim.overrideAttrs (old: {
+    postInstall = ''
+      substituteInPlace $out/autoload/copilot/agent.vim \
+        --replace "  let node = get(g:, 'copilot_node_command', ''\'''\')" \
+                  "  let node = get(g:, 'copilot_node_command', '${nodejs}/bin/node')"
+    '';
+  });
+
   cpsm = super.cpsm.overrideAttrs (old: {
     nativeBuildInputs = [ cmake ];
     buildInputs = [
