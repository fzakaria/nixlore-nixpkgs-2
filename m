From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/fish: simplify config guards
Date: Mon, 09 Aug 2021 05:24:06 +0000
Message-ID: <133220.patch.e98be7a7ec2b@nixpkgs.nixlore.dev>
In-Reply-To: <133220@nixpkgs.nixlore.dev>
References: <133220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133220/commits/e98be7a7ec2bb0545f2ddde715cac9ec50766e8f
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 30 +++++++-----------------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 8dd7101947fa..ba78605cf387 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -196,32 +196,21 @@ in
         etc."fish/config.fish".text = ''
         # /etc/fish/config.fish: DO NOT EDIT -- this file has been generated automatically.
 
-        # if we haven't sourced the general config, do it
-        if not set -q __fish_nixos_general_config_sourced
-          ${sourceEnv "shellInit"}
+        # Only execute this file once per shell.
+        set -q __fish_nixos_config_sourced; and exit
+        set -g __fish_nixos_config_sourced 1
 
-          ${cfg.shellInit}
+        ${sourceEnv "shellInit"}
 
-          # and leave a note so we don't source this config section again from
-          # this very shell (children will source the general config anew)
-          set -g __fish_nixos_general_config_sourced 1
-        end
+        ${cfg.shellInit}
 
-        # if we haven't sourced the login config, do it
-        status --is-login; and not set -q __fish_nixos_login_config_sourced
-        and begin
+        status --is-login; and begin
           ${sourceEnv "loginShellInit"}
 
           ${cfg.loginShellInit}
-
-          # and leave a note so we don't source this config section again from
-          # this very shell (children will source the general config anew)
-          set -g __fish_nixos_login_config_sourced 1
         end
 
-        # if we haven't sourced the interactive config, do it
-        status --is-interactive; and not set -q __fish_nixos_interactive_config_sourced
-        and begin
+        status --is-interactive; and begin
           ${fishAbbrs}
           ${fishAliases}
 
@@ -229,11 +218,6 @@ in
 
           ${cfg.promptInit}
           ${cfg.interactiveShellInit}
-
-          # and leave a note so we don't source this config section again from
-          # this very shell (children will source the general config anew,
-          # allowing configuration changes in, e.g, aliases, to propagate)
-          set -g __fish_nixos_interactive_config_sourced 1
         end
       '';
       }
