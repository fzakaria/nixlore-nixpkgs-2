From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/nebula: Remove default punch option in favor of setting it through the settings option
Date: Mon, 01 Feb 2021 02:49:15 +0000
Message-ID: <111518.patch.17430ea40a12@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518/commits/17430ea40a12de82bb846edd23901425c9b96c1a
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index b936b2a1cf38..6402262b59cb 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -85,14 +85,6 @@ in
               description = "Port number to listen on.";
             };
 
-            punch = mkOption {
-              type = types.bool;
-              default = true;
-              description = ''
-                Continues to punch inbound/outbound at a regular interval to avoid expiration of firewall nat mappings.
-              '';
-            };
-
             tun.disable = mkOption {
               type = types.bool;
               default = false;
@@ -164,9 +156,6 @@ in
             host = netCfg.listen.host;
             port = netCfg.listen.port;
           };
-          punchy = {
-            punch = netCfg.punch;
-          };
           tun = {
             disabled = netCfg.tun.disable;
             dev = if (netCfg.tun.device != null) then netCfg.tun.device else "nebula.${netName}";
