From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: wait for network to be up when wifi provider is enabled
Date: Wed, 10 Aug 2022 06:20:34 +0000
Message-ID: <185863.patch.c7ac7ad859da@nixpkgs.nixlore.dev>
In-Reply-To: <185863@nixpkgs.nixlore.dev>
References: <185863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185863/commits/c7ac7ad859dab0196bf43419a00ffd0f9f56edd0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee0b8a7eaa96a0b4462870c2367aa96121d565bf)
---
 nixos/modules/services/desktops/geoclue2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index 60a34dd65631..c46767ff1a0b 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -216,6 +216,7 @@ in
         # we can't be part of a system service, and the agent should
         # be okay with the main service coming and going
         wantedBy = [ "default.target" ];
+        after = lib.optionals cfg.enableWifi [ "network-online.target" ];
         unitConfig.ConditionUser = "!@system";
         serviceConfig = {
           Type = "exec";
