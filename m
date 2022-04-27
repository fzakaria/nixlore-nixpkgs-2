From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include zstd in module dependencies
Date: Wed, 27 Apr 2022 09:40:44 +0000
Message-ID: <143238.rc859593346@nixpkgs.nixlore.dev>
In-Reply-To: <143238.rc738565749@nixpkgs.nixlore.dev>
References: <143238@nixpkgs.nixlore.dev> <143238.rc738565749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143238#discussion_r859593346
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -54,7 +54,9 @@ let
>      hasAttr getAttr optional optionals optionalString optionalAttrs maintainers platforms;
>  
>    # Dependencies that are required to build kernel modules
> -  moduleBuildDependencies = optional (lib.versionAtLeast version "4.14") libelf;
> +  moduleBuildDependencies =
> +    optional (lib.versionAtLeast version "4.14") libelf
> +    ++ optional (lib.versionAtLeast version "5.13") zstd;

would be nice to link that in a comment or in the commit message, but no big deal
