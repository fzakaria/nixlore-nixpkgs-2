From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/woodpecker-agents: simplify 'extraGroups' handling
Date: Sat, 18 Mar 2023 17:08:50 +0000
Message-ID: <221877.patch.eb3bea6359b5@nixpkgs.nixlore.dev>
In-Reply-To: <221877@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877/commits/eb3bea6359b56048835f2a31bb1505eb6f793908
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/woodpecker/agents.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
index 6da3ad7b73b1..10ad94cee7bd 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/agents.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
@@ -25,8 +25,8 @@ let
       };
 
       extraGroups = lib.mkOption {
-        default = null;
-        type = lib.types.nullOr (lib.types.listOf lib.types.str);
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
         example = [ "podman" ];
         description = lib.mdDoc ''
           Additional groups for the systemd service.
@@ -58,7 +58,7 @@ let
       wants = [ "network-online.target" ];
       serviceConfig = {
         DynamicUser = true;
-        SupplementaryGroups = lib.optionals (agentCfg.extraGroups != null) agentCfg.extraGroups;
+        SupplementaryGroups = agentCfg.extraGroups;
         EnvironmentFile = agentCfg.environmentFile;
         ExecStart = lib.getExe agentCfg.package;
         Restart = "on-failure";
