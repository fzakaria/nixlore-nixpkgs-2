From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Mon, 12 Jun 2023 21:31:53 +0000
Message-ID: <237425.rc1227265765@nixpkgs.nixlore.dev>
In-Reply-To: <237425.rc1227258533@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.rc1227258533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1227265765
X-GitHub-Login: Artturin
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

without using buildPackages or nativeBuildInputs lndir will be for host not for build and cross won't work

trivial-builders inherits lndir from buildPackages https://github.com/NixOS/nixpkgs/blob/9e1c5fd098a2a663e3279e42af96fd7235499bc9/pkgs/top-level/stage.nix#L108
