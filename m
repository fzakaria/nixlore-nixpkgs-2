From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/console: fix cross-compiling
Date: Wed, 20 Oct 2021 00:26:27 +0000
Message-ID: <142272.patch.661207ce7e2b@nixpkgs.nixlore.dev>
In-Reply-To: <142272@nixpkgs.nixlore.dev>
References: <142272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142272/commits/661207ce7e2b989ffa6456cf61a22800741cd364
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 98f942ee63f5..168bebd8d06a 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -116,7 +116,7 @@ in
     { console.keyMap = with config.services.xserver;
         mkIf cfg.useXkbConfig
           (pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
-            '${pkgs.ckbcomp}/bin/ckbcomp' \
+            '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
               ${optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
                 "-I${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
               } \
