From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Thu, 13 Apr 2023 02:10:10 +0000
Message-ID: <169116.rc1164891630@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1164376744@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1164376744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1164891630
X-GitHub-Login: ElvishJerricco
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

@lilyinstarlight How about this?

```diff
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 6a811ff5872..0fcd3c10219 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -176,14 +176,16 @@ let
 in
 
 {
-  imports = [(mkIf config.boot.initrd.network.enable {
+  config = mkMerge [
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
@@ -450,6 +452,7 @@ in
               bindsTo = [ "systemd-networkd.service" ];
           };
       };
-  };
+  })
 
+  ];
 }
```

Staying at the same indentation level as the `config` name is a little awkward but it seems the best option at the moment
