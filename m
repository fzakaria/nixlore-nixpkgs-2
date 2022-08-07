From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:53:56 +0000
Message-ID: <171949.rc939708453@nixpkgs.nixlore.dev>
In-Reply-To: <171949.rc939703861@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.rc939703861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939708453
X-GitHub-Login: illustris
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

The style of indentation here is the same as it was before this PR. The commit in this PR fixes a bug in the way the attrsets are merged. I will be leaving the style of the code here unchanged in this PR.
