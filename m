From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include zstd in module dependencies
Date: Thu, 28 Oct 2021 21:19:20 +0000
Message-ID: <143238.rc738782965@nixpkgs.nixlore.dev>
In-Reply-To: <143238.rc738565749@nixpkgs.nixlore.dev>
References: <143238@nixpkgs.nixlore.dev> <143238.rc738565749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143238#discussion_r738782965
X-GitHub-Login: eadwu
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

I think that's different than kernel modules, I believe that should be covered by the `zstd` in the kernel's derivation or the in-tree `zstd` code in the kernel.

This is just for a dependency for out-of-tree modules would be need to be compressed with `MODULE_COMPRESS_ZSTD`.

It's been a while since it was introduced, so I don't remember the exact version but I followed https://www.phoronix.com/scan.php?page=news_item&px=Linux-5.13-Zstd-Modules from a search.
