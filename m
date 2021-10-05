From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/79] nixos/containers-next: implement small wrapper for nspawn port-forwards
Date: Tue, 05 Oct 2021 19:46:28 +0000
Message-ID: <140669.patch.606875906254@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/606875906254987f30c3fbd177b99a2d93ff2832
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposes a given `containerPort` to the host address. So if port 80
from the container is forwarded to the host's port 8080 and the
container uses `2001:DB8::42` and the host-side uses `2001:DB8::23` on
the veth-interface, then `[2001:DB::42]:80` will be available on the
host as `[2001:DB8::2]:8080`.
---
 .../virtualisation/containers-next.nix        | 67 ++++++++++++++++---
 1 file changed, 58 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index fa026bb579c3..6152b3300618 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -2,15 +2,6 @@
 
 with lib;
 
-# TODO
-# * general networking (imperative)
-# * DNS
-#   * DHCP setzt Records
-# * MACVLAN
-# * Isolation
-# * Migration
-# * rootfs
-
 let
   cfg = config.nixos.containers.instances;
 
@@ -140,6 +131,7 @@ let
                 Virtualization = "container";
                 Name = "host0";
               };
+              linkConfig.RequiredForOnline = "no";
               dhcpConfig.UseTimezone = "yes";
               networkConfig = {
                 DHCP = "yes";
@@ -166,6 +158,7 @@ let
           Boot = false;
           Parameters = "${container.config.system.build.toplevel}/init";
           Ephemeral = yesNo config.ephemeral;
+          KillSignal = "SIGRTMIN+3";
         }
         (mkIf (!config.ephemeral) {
           LinkJournal = mkDefault "guest";
@@ -182,6 +175,9 @@ let
         (mkIf (config.zone != null) {
           Zone = config.zone;
         })
+        (mkIf (config.forwardPorts != []) {
+          Port = config.forwardPorts;
+        })
       ];
     }
     (mkIf (!config.sharedNix) {
@@ -275,6 +271,59 @@ in {
             '';
           };
 
+          forwardPorts = mkOption {
+            default = [];
+            example = literalExample
+              ''
+                [
+                  { containerPort = 80; hostPort = 8080; protocol = "tcp"; }
+                ]
+              '';
+
+            type = types.listOf (types.submodule {
+              options = {
+                containerPort = mkOption {
+                  type = types.nullOr types.port;
+                  default = null;
+                  description = ''
+                    Port to forward on the container-side. If <literal>null</literal>, the
+                    <xref linkend="opt-nixos.containers.instances._name_.forwardPorts._.hostPort" />-option
+                    will be used.
+                  '';
+                };
+
+                hostPort = mkOption {
+                  type = types.port;
+                  description = ''
+                    Source port on the host-side.
+                  '';
+                };
+
+                protocol = mkOption {
+                  default = "tcp";
+                  type = types.enum [ "udp" "tcp" ];
+                  description = ''
+                    Protocol specifier for the port-forward between host and container.
+                  '';
+                };
+              };
+            });
+
+            apply = map
+              ({ containerPort ? null, hostPort, protocol }:
+                let
+                  host = toString hostPort;
+                  container = if containerPort == null then host else toString containerPort;
+                in
+                  "${protocol}:${host}:${container}");
+
+            description = ''
+              Define port-forwarding from a container to host. See <literal>--port</literal>-section
+              of <citerefentry><refentrytitle>systemd-nspawn</refentrytitle><manvolnum>1</manvolnum>
+              </citerefentry> for further information.
+            '';
+          };
+
           config = mkOption {
             description = ''
               NixOS configuration for the container. See <citerefentry>
