From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Fri, 01 Mar 2024 12:41:55 +0000
Message-ID: <223148.rc1508930839@nixpkgs.nixlore.dev>
In-Reply-To: <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1508930839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -5,10 +5,18 @@ let
> [...]
>    poolName = "rss-bridge";
>  
> -  whitelist = pkgs.writeText "rss-bridge_whitelist.txt"
> -    (concatStringsSep "\n" cfg.whitelist);
> +  configAttr = { FileCache.path = "${cfg.dataDir}/cache/"; } // cfg.config;
> +  cfgHalf = lib.attrsets.mapAttrsRecursive (path: value: let
> +    envName = lib.toUpper ("RSSBRIDGE_" + lib.concatStringsSep "_" path);
> +    envValue = if lib.isList value then lib.concatStringsSep "," value else if lib.isBool value then lib.boolToString value else builtins.toString value;

```suggestion
    envValue = if lib.isList value then
      lib.concatStringsSep "," value
    else if lib.isBool value then
      lib.boolToString value
    else
      toString value;
```
Lets make this a bit more readable
