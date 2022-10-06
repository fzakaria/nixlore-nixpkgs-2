From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 16:46:33 +0000
Message-ID: <194698.rc989275573@nixpkgs.nixlore.dev>
In-Reply-To: <194698.rc989224323@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev> <194698.rc989224323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#discussion_r989275573
X-GitHub-Login: Ericson2314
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

@alyssais just more correct for NetBSD, but when I went to build FreeBSD Make with NetBSD Make or something like that it *did* break.
