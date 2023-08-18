From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/woodpecker-agents: fix typos in doc
Date: Fri, 18 Aug 2023 13:40:48 +0000
Message-ID: <249964.patch.7d246a2873ea@nixpkgs.nixlore.dev>
In-Reply-To: <249964@nixpkgs.nixlore.dev>
References: <249964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249964/commits/7d246a2873ea045ce7b2381f72a76f701f5abbd9
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the backend is `local`, not `exec`.

`environmentFile` is supposed to be a list.
---
 .../services/continuous-integration/woodpecker/agents.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
index fb86e854d294..62719ee934af 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/agents.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
@@ -116,16 +116,16 @@ in
 
             extraGroups = [ "podman" ];
 
-            environmentFile = "/run/secrets/woodpecker/agent-secret.txt";
+            environmentFile = [ "/run/secrets/woodpecker/agent-secret.txt" ];
           };
 
           exec = {
             environment = {
               WOODPECKER_SERVER = "localhost:9000";
-              WOODPECKER_BACKEND = "exec";
+              WOODPECKER_BACKEND = "local";
             };
 
-            environmentFile = "/run/secrets/woodpecker/agent-secret.txt";
+            environmentFile = [ "/run/secrets/woodpecker/agent-secret.txt" ];
           };
         };
         description = lib.mdDoc "woodpecker-agents configurations";
