From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: further cleanup config after drop of 4.9
Date: Sat, 03 Dec 2022 12:35:59 +0000
Message-ID: <203682.rc1038772099@nixpkgs.nixlore.dev>
In-Reply-To: <203682.patch.13f89aee64e9@nixpkgs.nixlore.dev>
References: <203682@nixpkgs.nixlore.dev> <203682.patch.13f89aee64e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203682#discussion_r1038772099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -55,8 +55,7 @@ let
>      hasAttr getAttr optional optionals optionalString optionalAttrs maintainers platforms;
>  
>    # Dependencies that are required to build kernel modules
> -  moduleBuildDependencies = [ perl ]
> -    ++ optional (lib.versionAtLeast version "4.14") libelf
> +  moduleBuildDependencies = [ libelf perl ]

Nit: if you don't swap the order here, it will be easier to verify that the change is really no-op on all (Hydra's) builds.
