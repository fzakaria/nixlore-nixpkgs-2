From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Mon, 12 Jun 2023 21:23:10 +0000
Message-ID: <237425.rc1227258533@nixpkgs.nixlore.dev>
In-Reply-To: <237425.patch.34bd54052818@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.patch.34bd54052818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1227258533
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

```suggestion
        ${lib.getExe buildPackages.lndir} -silent $i $out
```

or just use nativeBuildInputs
