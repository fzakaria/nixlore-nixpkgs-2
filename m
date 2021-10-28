From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include zstd in module dependencies
Date: Thu, 28 Oct 2021 19:27:00 +0000
Message-ID: <143238.rc738686337@nixpkgs.nixlore.dev>
In-Reply-To: <143238.rc738565749@nixpkgs.nixlore.dev>
References: <143238@nixpkgs.nixlore.dev> <143238.rc738565749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143238#discussion_r738686337
X-GitHub-Login: samueldr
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

Furthermore: `5.9` [seems to be the lower bound](https://github.com/NixOS/nixpkgs/blob/50341b0cd8c5acba28ad63c9d1ff29ec3d66c173/nixos/modules/system/boot/stage-1.nix#L573-L577).
