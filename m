From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/woodpecker-agents: fix 'podman' example
Date: Fri, 18 Aug 2023 13:40:47 +0000
Message-ID: <249964.patch.f7151209c413@nixpkgs.nixlore.dev>
In-Reply-To: <249964@nixpkgs.nixlore.dev>
References: <249964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249964/commits/f7151209c413d0ba51d2986e9e942eb37610b06c
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name should match the fact that we're using `podman` instead of
`docker`.

And the group was wrong.
---
 .../services/continuous-integration/woodpecker/agents.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
index cc5b903afd59..fb86e854d294 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/agents.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
@@ -107,14 +107,14 @@ in
         default = { };
         type = lib.types.attrsOf agentModule;
         example = {
-          docker = {
+          podman = {
             environment = {
               WOODPECKER_SERVER = "localhost:9000";
               WOODPECKER_BACKEND = "docker";
               DOCKER_HOST = "unix:///run/podman/podman.sock";
             };
 
-            extraGroups = [ "docker" ];
+            extraGroups = [ "podman" ];
 
             environmentFile = "/run/secrets/woodpecker/agent-secret.txt";
           };
