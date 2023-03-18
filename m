From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/woodpecker-agents: use list for environment files
Date: Sat, 18 Mar 2023 17:08:49 +0000
Message-ID: <221877.patch.c3afdb82db6c@nixpkgs.nixlore.dev>
In-Reply-To: <221877@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877/commits/c3afdb82db6c9c9157329e3b74cc514fecedf441
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/woodpecker/agents.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
index e8e683a72d5f..6da3ad7b73b1 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/agents.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
@@ -34,9 +34,9 @@ let
       };
 
       environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        example = "/var/secrets/woodpecker-agent.env";
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        example = [ "/var/secrets/woodpecker-agent.env" ];
         description = lib.mdDoc ''
           File to load environment variables
           from. This is helpful for specifying secrets.
@@ -59,7 +59,7 @@ let
       serviceConfig = {
         DynamicUser = true;
         SupplementaryGroups = lib.optionals (agentCfg.extraGroups != null) agentCfg.extraGroups;
-        EnvironmentFile = lib.optional (agentCfg.environmentFile != null) agentCfg.environmentFile;
+        EnvironmentFile = agentCfg.environmentFile;
         ExecStart = lib.getExe agentCfg.package;
         Restart = "on-failure";
         RestartSec = 15;
