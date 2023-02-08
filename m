From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Wed, 08 Feb 2023 08:39:54 +0000
Message-ID: <209045.c1422229553@nixpkgs.nixlore.dev>
In-Reply-To: <209045@nixpkgs.nixlore.dev>
References: <209045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045#issuecomment-1422229553
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or this variant:
```diff
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 305458c6654..5f56390a6dc 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -179,6 +179,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 - `services.chronyd` is now started with additional systemd sandbox/hardening options for better security.

 - `services.dhcpcd` service now don't solicit or accept IPv6 Router Advertisements on interfaces that use static IPv6 addresses.
+  If network uses both IPv6 unique local addresses (ULA) and global IPv6 addresses distributed via SLAAC, must add the parameter `networking.dhcpcd.forceIPv6rs = true;`.

 - The module `services.headscale` was refactored to be compliant with [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). To be precise, this means that the following things have changed:

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 9a0b29fbe5a..abab86760a2 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -83,7 +83,7 @@ let

       ${cfg.extraConfig}

-      ${optionalString config.networking.enableIPv6 noIPv6rs}
+      ${optionalString (config.networking.enableIPv6 && (!cfg.forceIPv6rs)) noIPv6rs}
     '';

   exitHook = pkgs.writeText "dhcpcd.exit-hook"
@@ -160,6 +160,15 @@ in
       '';
     };

+    networking.dhcpcd.forceIPv6rs = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Forced use of ipv6 router advertisement if static addresses are used.
+        For example, when used on a network IPv6 unique local address (ULA).
+      '';
+    };
+
     networking.dhcpcd.runHook = mkOption {
       type = types.lines;
       default = "";

```
