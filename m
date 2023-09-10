From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/promtail: use utils.escapeSystemdExecArgs instead of lib.escapeShellArgs
Date: Sun, 10 Sep 2023 11:32:23 +0000
Message-ID: <254381.patch.4636c300a5ac@nixpkgs.nixlore.dev>
In-Reply-To: <254381@nixpkgs.nixlore.dev>
References: <254381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254381/commits/4636c300a5ac645d5aa35b56db55ca12252ea54f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's the more correct function
---
 nixos/modules/services/logging/promtail.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index 9db82fd42b28..92bd017a33b4 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }: with lib;
+{ config, lib, utils, pkgs, ... }: with lib;
 let
   cfg = config.services.promtail;
 
@@ -45,7 +45,7 @@ in {
         Restart = "on-failure";
         TimeoutStopSec = 10;
 
-        ExecStart = "${pkgs.promtail}/bin/promtail -config.file=${prettyJSON cfg.configuration} ${escapeShellArgs cfg.extraFlags}";
+        ExecStart = "${pkgs.promtail}/bin/promtail -config.file=${prettyJSON cfg.configuration} ${utils.escapeSystemdExecArgs cfg.extraFlags}";
 
         ProtectSystem = "strict";
         ProtectHome = true;
