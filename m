From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.libterminfo: fix build
Date: Thu, 22 Apr 2021 21:09:35 +0000
Message-ID: <120227.rc618740444@nixpkgs.nixlore.dev>
In-Reply-To: <120227.patch.caf1814a6f1e@nixpkgs.nixlore.dev>
References: <120227@nixpkgs.nixlore.dev> <120227.patch.caf1814a6f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120227#discussion_r618740444
X-GitHub-Login: SuperSandro2000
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

Are those missing $NIX_BUILD_CORES?
