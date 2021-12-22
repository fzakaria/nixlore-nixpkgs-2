From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Wed, 22 Dec 2021 21:16:21 +0000
Message-ID: <151795.c999884671@nixpkgs.nixlore.dev>
In-Reply-To: <151795@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#issuecomment-999884671
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working variant:
```
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 2c339350acd..16a7b95b5e4 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -205,6 +205,10 @@ in

         unitConfig.ConditionCapability = "CAP_NET_ADMIN";

+        environment = {
+          LD_PRELOAD = "${pkgs.llvmPackages_latest.compiler-rt}/lib/linux/libclang_rt.scudo-x86_64.so";
+        };
+
         serviceConfig =
           { Type = "forking";
             PIDFile = "/run/dhcpcd/pid";

```
