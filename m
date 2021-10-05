From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/79] nixos/tests/containers-next/basic: clean up
Date: Tue, 05 Oct 2021 19:47:23 +0000
Message-ID: <140669.patch.6d0511f5db90@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/6d0511f5db90350e78972e20bab7dc8229d9e89b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next/basic.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
index 2250648a5f00..465287b59e00 100644
--- a/nixos/tests/containers-next/basic.nix
+++ b/nixos/tests/containers-next/basic.nix
@@ -11,8 +11,6 @@ in {
   # of containers hosted on a different server.
   nodes.client = { pkgs, ... }: {
     virtualisation.vlans = [ 1 ];
-    boot.consoleLogLevel = 7;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux ];
     networking.firewall.extraCommands = ''
       ip46tables -A INPUT -i eth1 -j ACCEPT
     '';
@@ -37,8 +35,6 @@ in {
   # Demo server which hosts nspawn machines.
   nodes.server = { pkgs, lib, ... }: {
     virtualisation.vlans = [ 1 ];
-    systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-    boot.consoleLogLevel = 7;
 
     # Local authoritative DNS server. Used to confirm how DNS is handled by nspawn by default.
     services.bind = {
@@ -92,7 +88,6 @@ in {
           }
         ];
         system-config = { pkgs, ... }: {
-          environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
           networking.firewall.allowedTCPPorts = [ 80 ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
           services.openssh.enable = true;
@@ -159,7 +154,6 @@ in {
       ];
     };
 
-    # FIXME probably provide a nicer API here
     systemd.network.networks."20-ve-container0".routes = [
       { routeConfig.Destination = "fd24::2"; }
     ];
@@ -179,7 +173,6 @@ in {
     };
 
     programs.mtr.enable = true;
-    environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
 
     # Needed to make sure that the DHCPServer of `systemd-networkd' properly works and
     # can assign IPv4 addresses to containers.
