From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/79] nixos/containers-next: remove forwardPorts option
Date: Tue, 05 Oct 2021 19:47:19 +0000
Message-ID: <140669.patch.be5fa640bbc7@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/be5fa640bbc743f66cd1b7aedad95e6fc81573d7
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this is needed to e.g. forward port 80 to the host's 8080, you can still
do

    systemd.nspawn.<container name>.networkConfig = {
      Port = [
        "tcp:8080:80"
      ];
    };

An important point of this is to make use of the underlying APIs as much
as possible.

I dropped the imperative parts for now entirely, that requires some
additional refactoring anyways.
---
 .../containers-next/default.nix               | 56 -------------------
 nixos/tests/containers-next-imperative.nix    |  3 -
 2 files changed, 59 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 6e79d126c256..ce8cf9e583da 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -187,9 +187,6 @@ let
         (mkIf (config.zone != null) {
           Zone = config.zone;
         })
-        (mkIf (config.forwardPorts != []) {
-          Port = config.forwardPorts;
-        })
       ];
     }
     (mkIf (!config.sharedNix) {
@@ -355,59 +352,6 @@ in {
             '';
           };
 
-          forwardPorts = mkOption {
-            default = [];
-            example = literalExpression
-              ''
-                [
-                  { containerPort = 80; hostPort = 8080; protocol = "tcp"; }
-                ]
-              '';
-
-            type = types.listOf (types.submodule {
-              options = {
-                containerPort = mkOption {
-                  type = types.nullOr types.port;
-                  default = null;
-                  description = ''
-                    Port to forward on the container-side. If <literal>null</literal>, the
-                    <xref linkend="opt-nixos.containers.instances._name_.forwardPorts._.hostPort" />-option
-                    will be used.
-                  '';
-                };
-
-                hostPort = mkOption {
-                  type = types.port;
-                  description = ''
-                    Source port on the host-side.
-                  '';
-                };
-
-                protocol = mkOption {
-                  default = "tcp";
-                  type = types.enum [ "udp" "tcp" ];
-                  description = ''
-                    Protocol specifier for the port-forward between host and container.
-                  '';
-                };
-              };
-            });
-
-            apply = map
-              ({ containerPort ? null, hostPort, protocol }:
-                let
-                  host = toString hostPort;
-                  container = if containerPort == null then host else toString containerPort;
-                in
-                  "${protocol}:${host}:${container}");
-
-            description = ''
-              Define port-forwarding from a container to host. See <literal>--port</literal>-section
-              of <citerefentry><refentrytitle>systemd-nspawn</refentrytitle><manvolnum>1</manvolnum>
-              </citerefentry> for further information.
-            '';
-          };
-
           system-config = mkOption {
             description = ''
               NixOS configuration for the container. See <citerefentry>
diff --git a/nixos/tests/containers-next-imperative.nix b/nixos/tests/containers-next-imperative.nix
index 4da55f524e84..5eb8f5709727 100644
--- a/nixos/tests/containers-next-imperative.nix
+++ b/nixos/tests/containers-next-imperative.nix
@@ -167,7 +167,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
                 nixpkgs = "${../..}";
                 system-config = { pkgs, ... }: { services.nginx.enable = true; networking.firewall.allowedTCPPorts = [ 80 ]; };
                 network = {};
-                forwardPorts = [ { hostPort = 8080; containerPort = 80; } ];
               }
             ''}"
         )
@@ -178,8 +177,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         onlyimperative.wait_until_succeeds("ping -c4 foonet")
 
         onlyimperative.succeed("curl --fail -i >&2 foonet:80")
-        host_ip = onlyimperative.succeed("ip --json a s ve-foonet | jq '.[].addr_info|.[]|select(.local|startswith(\"192.168\"))|.local' -r | head -n1").strip()
-        onlyimperative.succeed(f"curl --fail -i >&2 {host_ip}:8080")
 
         onlyimperative.succeed("test -e /etc/systemd/network/20-ve-foonet.network")
 
