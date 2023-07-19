From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Wed, 19 Jul 2023 00:13:51 +0000
Message-ID: <237425.rc1267407882@nixpkgs.nixlore.dev>
In-Reply-To: <237425.rc1227258533@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.rc1227258533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1267407882
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -132,7 +141,12 @@ let
>          makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
>        '';
>  
> -    paths = [ neovim ];
> +    buildPhase = ''
> +      mkdir -p $out
> +      for i in ${neovim}; do
> +        ${lndir}/bin/lndir -silent $i $out

I am eager to complete this as this will unblock a bunch of features/makes them easier. I really dont wanna break cross build. Problem is I can't find any cross compile command that succeeds on master/unstable: `nix-build -A pkgsCross.aarch64-android.neovim` fails,   `nix build nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.neovim` fails too. Any recommendation ?
