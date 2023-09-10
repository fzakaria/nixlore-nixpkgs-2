From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/kea: use utils.escapeSystemdExecArgs instead of lib.escapeShellArgs
Date: Sun, 10 Sep 2023 11:32:19 +0000
Message-ID: <254381.patch.e05199d2d885@nixpkgs.nixlore.dev>
In-Reply-To: <254381@nixpkgs.nixlore.dev>
References: <254381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254381/commits/e05199d2d8859aa7e9768209493104a63b77dac6
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's the more correct function
---
 nixos/modules/services/networking/kea.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 945f4113bd47..d8a965841a37 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -1,5 +1,6 @@
 { config
 , lib
+, utils
 , pkgs
 , ...
 }:
@@ -298,7 +299,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${package}/bin/kea-ctrl-agent -c /etc/kea/ctrl-agent.conf ${lib.escapeShellArgs cfg.ctrl-agent.extraArgs}";
+        ExecStart = "${package}/bin/kea-ctrl-agent -c /etc/kea/ctrl-agent.conf ${utils.escapeSystemdExecArgs cfg.ctrl-agent.extraArgs}";
         KillMode = "process";
         Restart = "on-failure";
       } // commonServiceConfig;
@@ -338,7 +339,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${package}/bin/kea-dhcp4 -c /etc/kea/dhcp4-server.conf ${lib.escapeShellArgs cfg.dhcp4.extraArgs}";
+        ExecStart = "${package}/bin/kea-dhcp4 -c /etc/kea/dhcp4-server.conf ${utils.escapeSystemdExecArgs cfg.dhcp4.extraArgs}";
         # Kea does not request capabilities by itself
         AmbientCapabilities = [
           "CAP_NET_BIND_SERVICE"
@@ -385,7 +386,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${package}/bin/kea-dhcp6 -c /etc/kea/dhcp6-server.conf ${lib.escapeShellArgs cfg.dhcp6.extraArgs}";
+        ExecStart = "${package}/bin/kea-dhcp6 -c /etc/kea/dhcp6-server.conf ${utils.escapeSystemdExecArgs cfg.dhcp6.extraArgs}";
         # Kea does not request capabilities by itself
         AmbientCapabilities = [
           "CAP_NET_BIND_SERVICE"
@@ -430,7 +431,7 @@ in
       ];
 
       serviceConfig = {
-        ExecStart = "${package}/bin/kea-dhcp-ddns -c /etc/kea/dhcp-ddns.conf ${lib.escapeShellArgs cfg.dhcp-ddns.extraArgs}";
+        ExecStart = "${package}/bin/kea-dhcp-ddns -c /etc/kea/dhcp-ddns.conf ${utils.escapeSystemdExecArgs cfg.dhcp-ddns.extraArgs}";
         AmbientCapabilities = [
           "CAP_NET_BIND_SERVICE"
         ];
