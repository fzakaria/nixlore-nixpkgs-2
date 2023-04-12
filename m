From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 12 Apr 2023 22:10:54 +0000
Message-ID: <169116.rc1164701281@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1164376744@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1164376744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164701281
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -28,9 +28,160 @@ let
> [...]
>  
>  {
> +  imports = [(mkIf config.boot.initrd.network.enable {
> +    # Note this is if initrd.network.enable, not if
> +    # initrd.systemd.network.enable. By setting the latter and not the
> +    # former, the user retains full control over the configuration.
> +    boot.initrd.systemd.network = mkMerge [(genericDhcpNetworks true) interfaceNetworks];
> +  })];

Oof, I see what you mean now. I'd personally rather a reindentation than a `config`-depdendent `imports` hack, but I will defer to what others think since I don't feel all that strongly on it

A cheap trick you could do to avoid reindenting the file (since it's already a level down due to having `config` instead of just using the top-level attrset for config) is to change it like this:

```diff
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 6a811ff5872..6ab1c5d552b 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -175,15 +175,16 @@ let
 
 in
 
-{
-  imports = [(mkIf config.boot.initrd.network.enable {
+mkMerge [
+
+  (mkIf config.boot.initrd.network.enable {
     # Note this is if initrd.network.enable, not if
     # initrd.systemd.network.enable. By setting the latter and not the
     # former, the user retains full control over the configuration.
     boot.initrd.systemd.network = mkMerge [(genericDhcpNetworks true) interfaceNetworks];
-  })];
+  })
 
-  config = mkIf cfg.useNetworkd {
+  (mkIf cfg.useNetworkd {
 
     assertions = [ {
       assertion = cfg.defaultGatewayWindowSize == null;
@@ -450,6 +451,6 @@ in
               bindsTo = [ "systemd-networkd.service" ];
           };
       };
-  };
+  })
 
-}
+]
```

But idk how much better that really is
