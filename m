From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include zstd in module dependencies
Date: Thu, 28 Oct 2021 22:12:45 +0000
Message-ID: <143238.rc738810029@nixpkgs.nixlore.dev>
In-Reply-To: <143238.rc738565749@nixpkgs.nixlore.dev>
References: <143238@nixpkgs.nixlore.dev> <143238.rc738565749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143238#discussion_r738810029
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

Oh, sorry, I thought it was implied to be a continuation of that specific PR.

cateee is **the** thing to look at for these kind of things. And [indeed you're right with 5.13 here](https://cateee.net/lkddb/web-lkddb/MODULE_COMPRESS_ZSTD.html).

Don't mind me then!
