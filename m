From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 15:49:41 +0000
Message-ID: <194698.rc989218301@nixpkgs.nixlore.dev>
In-Reply-To: <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev> <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#discussion_r989218301
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -281,11 +281,12 @@ in lib.makeScopeWithSplicing
>  
>    # HACK: to ensure parent directories exist. This emulates GNU
>    # install’s -D option. No alternative seems to exist in BSD install.
> -  install = let binstall = writeText "binstall" ''
> -    #!${stdenv.shell}
> -    for last in $@; do true; done
> +  install = let binstall = writeScript "binstall" ''
> +    #!${runtimeShell}

Could just change to `writeShellScript` and make the shebang automatic if you want.
