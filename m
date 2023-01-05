From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Thu, 05 Jan 2023 05:02:31 +0000
Message-ID: <209045.c1371784277@nixpkgs.nixlore.dev>
In-Reply-To: <209045@nixpkgs.nixlore.dev>
References: <209045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045#issuecomment-1371784277
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this stop accepting router advertisements on all interfaces when one interface has a static IPv6 address set?

Yes, it will stop accepting temporary dynamic IPv6 addresses on all interfaces.

I could not write a function to generate this variant configuration:
```
interface eth1
noipv6rs
interface eth3
noipv6rs
```
But in this case all parameters from `dhcpcd.extraConfig` will be applied to the last interface. Then the code should be placed below `${cfg.extraConfig}`

I tried this variant, but it doesn't fit:
```diff
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index ac5d45a65e3..a9cfdc30e7f 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -23,6 +23,8 @@ let
     ++ concatLists (attrValues (mapAttrs (n: v: v.interfaces) config.networking.bonds))
     ++ config.networking.dhcpcd.denyInterfaces;

+  staticIPv6Addresse = map (i: i.name) (filter (i: i.ipv6.addresses != [ ]) interfaces);
+
   arrayAppendOrNull = a1: a2: if a1 == null && a2 == null then null
     else if a1 == null then a2 else if a2 == null then a1
       else a1 ++ a2;
@@ -75,6 +77,12 @@ let
       ''}

       ${cfg.extraConfig}
+
+      ${optionalString (config.networking.enableIPv6 && (any (i: i.ipv6.addresses != [ ]) interfaces)) ''
+        # Don't solicit or accept IPv6 Router Advertisements if enabled static IPv6 addresses
+        interface ${toString staticIPv6Addresse}
+        noipv6rs
+      ''}
     '';
```
Only works for one interface. With multiple interfaces there will be an error.
