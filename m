From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Fri, 14 Oct 2022 14:38:11 +0000
Message-ID: <195511.rc995835259@nixpkgs.nixlore.dev>
In-Reply-To: <195511.rc995118115@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.rc995118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r995835259
X-GitHub-Login: lheckemann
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

Not quite -- this `buildEnv` is what will end up at /run/current-system, not just the build deps.
