From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lock-kernel-modules: use `udevadm settle`
Date: Sat, 18 Sep 2021 19:49:30 +0000
Message-ID: <138001.c922364152@nixpkgs.nixlore.dev>
In-Reply-To: <138001@nixpkgs.nixlore.dev>
References: <138001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138001#issuecomment-922364152
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WARNING: This update breaks IPv4 protokol in use hardening mode mode on linux kernels 5.13 and above.

Temporary fix:
```diff
diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index a4a2e8b1ff8..b0626bc890d 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -38,6 +38,11 @@ with lib;
   security.apparmor.enable = mkDefault true;
   security.apparmor.killUnconfinedConfinables = mkDefault true;

+  boot.kernelModules = [
+    # In kernel version 5.13 and higher, the af_packet module is trying to loading after modules are locked.
+    "af_packet"
+  ];
+
   boot.kernelParams = [
     # Slab/slub sanity checks, redzoning, and poisoning
     "slub_debug=FZP"

```
