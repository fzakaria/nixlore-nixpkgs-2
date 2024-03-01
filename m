From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Fri, 01 Mar 2024 12:41:14 +0000
Message-ID: <223148.rc1508930091@nixpkgs.nixlore.dev>
In-Reply-To: <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1508930091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -5,10 +5,18 @@ let
>  
>    poolName = "rss-bridge";
>  
> -  whitelist = pkgs.writeText "rss-bridge_whitelist.txt"
> -    (concatStringsSep "\n" cfg.whitelist);
> +  configAttr = { FileCache.path = "${cfg.dataDir}/cache/"; } // cfg.config;

```suggestion
  configAttr = lib.recursiveUpdate { FileCache.path = "${cfg.dataDir}/cache/"; } cfg.config;
```
otherwise specifying just FileCache will delete the path
