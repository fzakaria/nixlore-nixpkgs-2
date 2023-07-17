From: "Wu Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Support nix.settings.use-xdg-base-directories
Date: Mon, 17 Jul 2023 03:38:14 +0000
Message-ID: <243899.patch.4857a548098f@nixpkgs.nixlore.dev>
In-Reply-To: <243899@nixpkgs.nixlore.dev>
References: <243899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243899/commits/4857a548098fe953a11439aa062d6486bd382172
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #243826
---
 nixos/modules/config/users-groups.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 4c9e286ea5fd..cbbc90b52d67 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -680,7 +680,14 @@ in {
     }) (filterAttrs (_: u: u.packages != []) cfg.users);
 
     environment.profiles = [
-      "$HOME/.nix-profile"
+      (
+        if
+          config.nix.settings ? use-xdg-base-directories && config.nix.settings.use-xdg-base-directories
+        then
+          "\${XDG_STATE_HOME:-$HOME/.local/state}/nix/profile"
+        else
+        "$HOME/.nix-profile"
+      )
       "/etc/profiles/per-user/$USER"
     ];
 
