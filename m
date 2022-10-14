From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Fri, 14 Oct 2022 15:30:41 +0000
Message-ID: <195511.rc995887302@nixpkgs.nixlore.dev>
In-Reply-To: <195511.rc995118115@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.rc995118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r995887302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -140,6 +140,14 @@ let
>        pkgs.replaceDependency { inherit oldDependency newDependency drv; }
>      ) baseSystemAssertWarn config.system.replaceRuntimeDependencies;
>  
> +  systemWithBuildDeps = pkgs.buildEnv {
> +    inherit (system) name;

Right! I wrote this comment too soon and should've checked.
