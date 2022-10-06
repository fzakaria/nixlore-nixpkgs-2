From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 15:55:23 +0000
Message-ID: <194698.rc989224323@nixpkgs.nixlore.dev>
In-Reply-To: <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev> <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#discussion_r989224323
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -281,11 +281,12 @@ in lib.makeScopeWithSplicing
> [...]
> -    for last in $@; do true; done
> +  install = let binstall = writeScript "binstall" ''
> +    #!${runtimeShell}
> +    set -eu
> +    for last in "$@"; do true; done
>      mkdir -p $(dirname $last)
> -    xinstall "$@"
> +    @out@/bin/xinstall "$@"

Is this just because it's more correct, or did something break?
