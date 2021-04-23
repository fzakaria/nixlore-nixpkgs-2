From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.libterminfo: fix build
Date: Fri, 23 Apr 2021 03:17:03 +0000
Message-ID: <120227.rc618910893@nixpkgs.nixlore.dev>
In-Reply-To: <120227.rc618740444@nixpkgs.nixlore.dev>
References: <120227@nixpkgs.nixlore.dev> <120227.rc618740444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120227#discussion_r618910893
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -510,12 +510,19 @@ let
> [...]
> +    SHLIBINSTALLDIR = "$(out)/lib";
>      postPatch = ''
>        substituteInPlace term.c --replace /usr/share $out/share
>        substituteInPlace setupterm.c \
>          --replace '#include <curses.h>' 'void use_env(bool);'
>      '';
> +    postBuild = ''
> +      make -C $NETBSDSRCDIR/share/terminfo BINDIR=$out/share

good point, should have `$makeFlags`.
