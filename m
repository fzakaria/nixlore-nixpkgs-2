From: "Svenum" <43136984+Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tmux.nix
Date: Mon, 10 Jul 2023 19:09:45 +0000
Message-ID: <242693.patch.77502c2fea10@nixpkgs.nixlore.dev>
In-Reply-To: <242693@nixpkgs.nixlore.dev>
References: <242693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242693/commits/77502c2fea10cda41b8f56e7c5deaa810ef27baf
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because if you add something like "set -g @catppuccin_flavour 'latte'" it wont be work after loading the plugin.
---
 nixos/modules/programs/tmux.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index 4f452f1d7f9b..4d823f57fead 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -52,13 +52,14 @@ let
     set  -s escape-time       ${toString cfg.escapeTime}
     set  -g history-limit     ${toString cfg.historyLimit}
 
+    ${cfg.extraConfig}
+
     ${lib.optionalString (cfg.plugins != []) ''
     # Run plugins
     ${lib.concatMapStringsSep "\n" (x: "run-shell ${x.rtp}") cfg.plugins}
 
     ''}
 
-    ${cfg.extraConfig}
   '';
 
 in {
