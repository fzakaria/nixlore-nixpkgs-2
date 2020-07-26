From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: fix macvlan tests
Date: Sun, 26 Jul 2020 08:04:58 +0000
Message-ID: <93893.patch.8eca34dd167e@nixpkgs.nixlore.dev>
In-Reply-To: <93893@nixpkgs.nixlore.dev>
References: <93893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93893/commits/8eca34dd167e9a116d9a24ef890c65ce4a749c2a
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The range option still needs to be defined in dhcpd4 to be able to give out static IP addresses
---
 nixos/tests/networking.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index ebebbf90eb1a..83d4f6465b68 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -32,14 +32,14 @@ let
       services.dhcpd4 = {
         enable = true;
         interfaces = map (n: "eth${toString n}") vlanIfs;
-        extraConfig = ''
-        '' + flip concatMapStrings vlanIfs (n: ''
+        extraConfig = flip concatMapStrings vlanIfs (n: ''
           subnet 192.168.${toString n}.0 netmask 255.255.255.0 {
             option routers 192.168.${toString n}.1;
+            range 192.168.${toString n}.2 192.168.${toString n}.254;
           }
         '')
         ;
-        machines = lib.flip map vlanIfs (vlan:
+        machines = flip map vlanIfs (vlan:
           {
             hostName = "client${toString vlan}";
             ethernetAddress = qemu-flags.qemuNicMac vlan 1;
