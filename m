From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: Disable bond0 creation by bonding driver
Date: Mon, 21 Feb 2022 14:18:31 +0000
Message-ID: <161238.patch.eaae4c51ff82@nixpkgs.nixlore.dev>
In-Reply-To: <161238@nixpkgs.nixlore.dev>
References: <161238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161238/commits/eaae4c51ff82ac8b00d506002d640fd5cccad76a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux defaults to creating a `bond0` interface when modprobing the
`bonding` driver, because the `max_bonds` option defaults to `1`¹.

This `bond0` interface is created with the default bond mode
`balance-rr`, which is most often undesirable.
Networkd in turn is unable to change this mode, since it does not
implement netdev recreation on parameter mismatch².

If we instead default `max_bonds=0` the driver will be loaded, but no
default interface will be created, leaving networkd in a better position
to set up the network configuration.

[1] https://www.kernel.org/doc/Documentation/networking/bonding.txt
[2] https://github.com/systemd/systemd/issues/9627

Co-Authored-By: Graham Christensen <graham@grahamc.com>
---
 nixos/modules/system/boot/networkd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index ac1e4ef34b46..dabfc2a368f9 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1753,6 +1753,10 @@ in
 
     (mkIf config.systemd.network.enable {
 
+      boot.extraModprobeConfig = ''
+        options bonding max_bonds=0
+      '';
+
       users.users.systemd-network.group = "systemd-network";
 
       systemd.additionalUpstreamSystemUnits = [
