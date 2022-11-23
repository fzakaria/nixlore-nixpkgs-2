From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/tests: remove explicit useNetworkd
Date: Wed, 23 Nov 2022 09:37:10 +0000
Message-ID: <202488.patch.92da0814d765@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/92da0814d765be7bef6e0c3e302f4771329d6475
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since networkd is now enabled by default, we no longer need to enable
it explicitly.
---
 nixos/tests/all-tests.nix                                 | 4 ++--
 nixos/tests/avahi.nix                                     | 6 +-----
 nixos/tests/bird.nix                                      | 1 -
 nixos/tests/ferm.nix                                      | 4 ----
 nixos/tests/kea.nix                                       | 4 ----
 nixos/tests/owncast.nix                                   | 4 ----
 nixos/tests/systemd-bpf.nix                               | 2 --
 nixos/tests/systemd-machinectl.nix                        | 8 --------
 nixos/tests/systemd-networkd-dhcpserver-static-leases.nix | 4 ----
 nixos/tests/systemd-networkd-dhcpserver.nix               | 4 ----
 nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix   | 5 -----
 nixos/tests/systemd-networkd-vrf.nix                      | 4 ----
 nixos/tests/systemd-networkd.nix                          | 1 -
 nixos/tests/wireguard/wg-quick.nix                        | 2 +-
 14 files changed, 4 insertions(+), 49 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d3dc8b9ca08a..aa30fbb98ec3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -81,8 +81,8 @@ in {
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
-  avahi = handleTest ./avahi.nix {};
-  avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
+  avahi = handleTest ./avahi.nix { networkd = true; };
+  avahi-with-scripted-networking = handleTest ./avahi.nix { networkd = false; };
   babeld = handleTest ./babeld.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
diff --git a/nixos/tests/avahi.nix b/nixos/tests/avahi.nix
index c53a95903291..5927f4b668ab 100644
--- a/nixos/tests/avahi.nix
+++ b/nixos/tests/avahi.nix
@@ -24,11 +24,7 @@ import ./make-test-python.nix {
         publish.workstation = true;
         extraServiceFiles.ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
       };
-    } // pkgs.lib.optionalAttrs (networkd) {
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-      };
+      networking.useNetworkd = networkd;
     };
   in {
     one = cfg;
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index 822a7caea9ba..368f99cb1970 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -15,7 +15,6 @@ let
     environment.systemPackages = with pkgs; [ jq ];
 
     networking = {
-      useNetworkd = true;
       useDHCP = false;
       firewall.enable = false;
     };
diff --git a/nixos/tests/ferm.nix b/nixos/tests/ferm.nix
index be43877445eb..63b892e12728 100644
--- a/nixos/tests/ferm.nix
+++ b/nixos/tests/ferm.nix
@@ -11,7 +11,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         with pkgs.lib;
         {
           networking = {
-            dhcpcd.enable = false;
             interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::2"; prefixLength = 64; } ];
             interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.2"; prefixLength = 24; } ];
           };
@@ -21,9 +20,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         with pkgs.lib;
         {
           networking = {
-            dhcpcd.enable = false;
-            useNetworkd = true;
-            useDHCP = false;
             interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::1"; prefixLength = 64; } ];
             interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.1"; prefixLength = 24; } ];
           };
diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index b1d5894cc7cd..dc8e1ce95d2a 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -8,7 +8,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...}: {
       virtualisation.vlans = [ 1 ];
 
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.allowedUDPPorts = [ 67 ];
       };
@@ -58,10 +57,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
-        useDHCP = false;
         firewall.enable = false;
-        interfaces.eth1.useDHCP = true;
       };
     };
   };
diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
index debb34f5009d..442d710a43bc 100644
--- a/nixos/tests/owncast.nix
+++ b/nixos/tests/owncast.nix
@@ -5,16 +5,12 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   nodes = {
     client = { pkgs, ... }: with pkgs.lib; {
       networking = {
-        dhcpcd.enable = false;
         interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::2"; prefixLength = 64; } ];
         interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.2"; prefixLength = 24; } ];
       };
     };
     server = { pkgs, ... }: with pkgs.lib; {
       networking = {
-        dhcpcd.enable = false;
-        useNetworkd = true;
-        useDHCP = false;
         interfaces.eth1.ipv6.addresses = mkOverride 0 [ { address = "fd00::1"; prefixLength = 64; } ];
         interfaces.eth1.ipv4.addresses = mkOverride 0 [ { address = "192.168.1.1"; prefixLength = 24; } ];
 
diff --git a/nixos/tests/systemd-bpf.nix b/nixos/tests/systemd-bpf.nix
index e11347a2a817..fa5fe384b468 100644
--- a/nixos/tests/systemd-bpf.nix
+++ b/nixos/tests/systemd-bpf.nix
@@ -7,7 +7,6 @@ import ./make-test-python.nix ({ lib, ... }: {
     node1 = {
       virtualisation.vlans = [ 1 ];
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
         interfaces.eth1.ipv4.addresses = [
@@ -19,7 +18,6 @@ import ./make-test-python.nix ({ lib, ... }: {
     node2 = {
       virtualisation.vlans = [ 1 ];
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
         interfaces.eth1.ipv4.addresses = [
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index b8ed0c33e8e4..67c786253e58 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -7,10 +7,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
       # ... and revert unwanted defaults
       networking.useHostResolvConf = false;
 
-      # use networkd to obtain systemd network setup
-      networking.useNetworkd = true;
-      networking.useDHCP = false;
-
       # systemd-nspawn expects /sbin/init
       boot.loader.initScript.enable = true;
 
@@ -30,10 +26,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
     name = "systemd-machinectl";
 
     nodes.machine = { lib, ... }: {
-      # use networkd to obtain systemd network setup
-      networking.useNetworkd = true;
-      networking.useDHCP = false;
-
       # do not try to access cache.nixos.org
       nix.settings.substituters = lib.mkForce [ ];
 
diff --git a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
index a8254a158016..347f4f73e64d 100644
--- a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
+++ b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
@@ -10,7 +10,6 @@ import ./make-test-python.nix ({ lib, ... }: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
       };
@@ -42,11 +41,8 @@ import ./make-test-python.nix ({ lib, ... }: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
-        useDHCP = false;
         firewall.enable = false;
         interfaces.eth1 = {
-          useDHCP = true;
           macAddress = "02:de:ad:be:ef:01";
         };
       };
diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
index b52c1499718b..3a104501427e 100644
--- a/nixos/tests/systemd-networkd-dhcpserver.nix
+++ b/nixos/tests/systemd-networkd-dhcpserver.nix
@@ -11,7 +11,6 @@ import ./make-test-python.nix ({pkgs, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         firewall.enable = false;
       };
@@ -41,10 +40,7 @@ import ./make-test-python.nix ({pkgs, ...}: {
       virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
       networking = {
-        useNetworkd = true;
-        useDHCP = false;
         firewall.enable = false;
-        interfaces.eth1.useDHCP = true;
       };
     };
   };
diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
index 279b9aac8edb..a47f858ab6e8 100644
--- a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
+++ b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
@@ -167,7 +167,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       };
 
       networking = {
-        useNetworkd = true;
         useDHCP = false;
         # Consider enabling this in production and generating firewall rules
         # for fowarding/input from the configured interfaces so you do not have
@@ -274,10 +273,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     client = {
       virtualisation.vlans = [ 2 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-      networking = {
-        useNetworkd = true;
-        useDHCP = false;
-      };
 
       # make the network-online target a requirement, we wait for it in our test script
       systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
diff --git a/nixos/tests/systemd-networkd-vrf.nix b/nixos/tests/systemd-networkd-vrf.nix
index 3c18f788e927..4416eb6fdac6 100644
--- a/nixos/tests/systemd-networkd-vrf.nix
+++ b/nixos/tests/systemd-networkd-vrf.nix
@@ -10,7 +10,6 @@ in {
 
       networking = {
         useDHCP = false;
-        useNetworkd = true;
         firewall.checkReversePath = "loose";
       };
 
@@ -74,7 +73,6 @@ in {
       virtualisation.vlans = [ 1 ];
       networking = {
         useDHCP = false;
-        useNetworkd = true;
       };
 
       services.openssh.enable = true;
@@ -98,7 +96,6 @@ in {
       virtualisation.vlans = [ 2 ];
       networking = {
         useDHCP = false;
-        useNetworkd = true;
       };
 
       systemd.network = {
@@ -119,7 +116,6 @@ in {
       virtualisation.vlans = [ 2 ];
       networking = {
         useDHCP = false;
-        useNetworkd = true;
       };
 
       systemd.network = {
diff --git a/nixos/tests/systemd-networkd.nix b/nixos/tests/systemd-networkd.nix
index 6c423f4140b1..9cdb5c2b916a 100644
--- a/nixos/tests/systemd-networkd.nix
+++ b/nixos/tests/systemd-networkd.nix
@@ -1,7 +1,6 @@
 let generateNodeConf = { lib, pkgs, config, privk, pubk, peerId, nodeId, ...}: {
       imports = [ common/user-account.nix ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-      networking.useNetworkd = true;
       networking.useDHCP = false;
       networking.firewall.enable = false;
       virtualisation.vlans = [ 1 ];
diff --git a/nixos/tests/wireguard/wg-quick.nix b/nixos/tests/wireguard/wg-quick.nix
index bc2cba911888..7254dd5a6bac 100644
--- a/nixos/tests/wireguard/wg-quick.nix
+++ b/nixos/tests/wireguard/wg-quick.nix
@@ -18,6 +18,7 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
         extraConfig = {
           boot = lib.mkIf (kernelPackages != null) { inherit kernelPackages; };
           networking.firewall.allowedUDPPorts = [ 23542 ];
+          networking.useNetworkd = false;
           networking.wg-quick.interfaces.wg0 = {
             address = [ "10.23.42.1/32" "fc00::1/128" ];
             listenPort = 23542;
@@ -40,7 +41,6 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
         ip6 = "fd00::2";
         extraConfig = {
           boot = lib.mkIf (kernelPackages != null) { inherit kernelPackages; };
-          networking.useNetworkd = true;
           networking.wg-quick.interfaces.wg0 = {
             address = [ "10.23.42.2/32" "fc00::2/128" ];
             inherit (wg-snakeoil-keys.peer1) privateKey;
