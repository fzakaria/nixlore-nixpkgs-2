From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Reload (not restart) when only .network units change
Date: Tue, 29 Aug 2023 17:31:51 +0000
Message-ID: <249643.rc1309151135@nixpkgs.nixlore.dev>
In-Reply-To: <249643.rc1302675545@nixpkgs.nixlore.dev>
References: <249643@nixpkgs.nixlore.dev> <249643.rc1302675545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249643#discussion_r1309151135
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2812,9 +2812,15 @@ let
> [...]
>        environment.etc."systemd/networkd.conf" = renderConfig cfg.config;
>  
> -      systemd.services.systemd-networkd = {
> +      systemd.services.systemd-networkd = let
> +        isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
> +        reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
> +        nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
> +        unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);

Seems reasonable. I would want to keep the semantic names for clarity, so while it does end up adding a line but overall is fewer words. What do you think of:

```diff
diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 87afc5023253..756632a45f90 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -2814,8 +2814,9 @@ let
 
       systemd.services.systemd-networkd = let
         isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
-        reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
-        nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
+        partitionedUnitFiles = lib.partition isReloadableUnitFileName unitFiles;
+        reloadableUnitFiles = partitionedUnitFiles.right;
+        nonReloadableUnitFiles = partitionedUnitFiles.wrong;
         unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
       in {
         wantedBy = [ "multi-user.target" ];
```
