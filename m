From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:11:23 +0000
Message-ID: <171949.rc939703861@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.f723ee4efbe8@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.f723ee4efbe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939703861
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/yarn.nix b/nixos/modules/services/cluster/hadoop/yarn.nix
> @@ -178,18 +178,18 @@ in
>  
>        services.hadoop.gatewayRole.enable = true;
>  
> -      services.hadoop.yarnSiteInternal = with cfg.yarn.nodemanager; {
> -        "yarn.nodemanager.local-dirs" = localDir;
> +      services.hadoop.yarnSiteInternal = with cfg.yarn.nodemanager; mkMerge [ ({

```suggestion
      services.hadoop.yarnSiteInternal = with cfg.yarn.nodemanager; mkMerge [
        {
```
and indent the following blocks
