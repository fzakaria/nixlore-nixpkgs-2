From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup: review suggestions
Date: Thu, 28 Oct 2021 19:22:38 +0000
Message-ID: <143451.patch.c0deeb0592e3@nixpkgs.nixlore.dev>
In-Reply-To: <143451@nixpkgs.nixlore.dev>
References: <143451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143451/commits/c0deeb0592e3107258317992f7bbe50a0d04825d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/virtualisation/arion.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/arion.nix b/nixos/modules/virtualisation/arion.nix
index 41940341a0c6..38d5548d5e08 100644
--- a/nixos/modules/virtualisation/arion.nix
+++ b/nixos/modules/virtualisation/arion.nix
@@ -44,8 +44,7 @@ let
     };
   };
 
-  arionSettingsType =
-    (cfg.package.eval { modules = [ ]; }).type;
+  arionSettingsType = (cfg.package.eval { modules = [ ]; }).type;
 
 in
 {
@@ -55,7 +54,7 @@ in
       backend = mkOption {
         type = types.enum [ "podman-socket" "docker" ];
         description = ''
-          Which container implementation to use.
+          Which container engine to use.
         '';
       };
       package = mkOption {
@@ -90,9 +89,11 @@ in
       }
       (mkIf (cfg.backend == "podman-socket") {
         virtualisation.docker.enable = false;
-        virtualisation.podman.enable = true;
-        virtualisation.podman.dockerSocket.enable = true;
-        virtualisation.podman.defaultNetwork.dnsname.enable = true;
+        virtualisation.podman = {
+          enable = true;
+          dockerSocket.enable = true;
+          defaultNetwork.dnsname.enable = true;
+        };
 
         virtualisation.arion.docker.client.package = pkgs.docker-client;
       })
