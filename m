From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Wed, 30 Aug 2023 23:48:04 +0000
Message-ID: <247828.rc1310952312@nixpkgs.nixlore.dev>
In-Reply-To: <247828.rc1303215248@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.rc1303215248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1310952312
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -12,23 +13,18 @@ let
> [...]
> -
> -  imports =
> -    let cfgPath = [ "services" "adguardhome" ];
> -    in
> -    [
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "host" ]; to = cfgPath ++ [ "settings" "bind_host" ]; })
> -      (mkRenamedOptionModuleWith { sinceRelease = 2211; from = cfgPath ++ [ "port" ]; to = cfgPath ++ [ "settings" "bind_port" ]; })
> -    ];

I can't get this to work:

```nix
imports =
  let cfgPath = [ "services" "adguardhome" ];
  in
  [
    (mkRenamedOptionModuleWith { sinceRelease = 2311; from = cfgPath ++ [ "settings" "bind_host" ]; to = cfgPath ++ [ "host" ]; })
    (mkRenamedOptionModuleWith { sinceRelease = 2311; from = cfgPath ++ [ "settings" "bind_port" ]; to = cfgPath ++ [ "port" ]; })
  ];
  ```
  
  ```console
error: The option `nodes.client.services.adguardhome.settings' in module `/home/rhoriguchi/Sync/Git/nixpkgs/nixos/modules/services/networking/adguardhome.nix' would be a parent of the following options, but its type `null or (YAML value)' does not support nested options.
- option(s) with prefix `nodes.client.services.adguardhome.settings.bind_host' in module `/home/rhoriguchi/Sync/Git/nixpkgs/nixos/modules/services/networking/adguardhome.nix'
- option(s) with prefix `nodes.client.services.adguardhome.settings.bind_port' in module `/home/rhoriguchi/Sync/Git/nixpkgs/nixos/modules/services/networking/adguardhome.nix'
```
