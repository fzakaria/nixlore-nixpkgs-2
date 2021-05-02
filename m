From: "Jess Schallenberg" <jess.schallenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nftables: Undo removal of assertion
Date: Sun, 02 May 2021 14:31:55 +0000
Message-ID: <121517.patch.e2015568a6a6@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517/commits/e2015568a6a6cbd4140b76e5e7d29a5ca9ceb743
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces #121517 to a simple removal of the runtime check, so that nftables and firewall can not be enabled together, but if they are both loaded, nftables will still be able to reload its configuration.
---
 .../modules/services/networking/nftables.nix  | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 2f74592d6e29..1508518b8f09 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -14,15 +14,21 @@ in
         ''
           Whether to enable nftables.  nftables is a Linux-based packet
           filtering framework intended to replace frameworks like iptables.
+          
+          This conflicts with the standard networking firewall, so make sure to
+          disable it before using nftables.
 
-          If you use both the standard networking firewall and nftables,
-          you may have conflicting rules. Please see [1] for more information
-          on how iptables and nftables interact with each other.
-
-          Be aware that some applications (in particular, Docker and libvirt)
-          will load iptables themselves if it not already loaded.
-
-          [1]: https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting#Question_4._How_do_nftables_and_iptables_interact_when_used_on_the_same_system.3F
+          Note that if you have Docker enabled you will not be able to use
+          nftables without intervention. Docker uses iptables internally to
+          setup NAT for containers. This module disables the ip_tables kernel
+          module, however Docker automatically loads the module. Please see [1]
+          for more information.
+          
+          There are other programs that use iptables internally too, such as
+          libvirt. For information on how the two firewalls interact, see [2].
+          
+          [1]: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-289216273
+          [2]: https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting#Question_4._How_do_nftables_and_iptables_interact_when_used_on_the_same_system.3F
         '';
     };
     networking.nftables.ruleset = mkOption {
@@ -92,6 +98,11 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [{
+      assertion = config.networking.firewall.enable == false;
+      message = "You can not use nftables and iptables at the same time. networking.firewall.enable must be set to false.";
+    }];
+    boot.blacklistedKernelModules = [ "ip_tables" ];
     environment.systemPackages = [ pkgs.nftables ];
     systemd.services.nftables = {
       description = "nftables firewall";
