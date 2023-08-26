From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Sat, 26 Aug 2023 11:44:09 +0000
Message-ID: <251434.rc1306417741@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306125200@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306125200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306417741
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -145,6 +145,7 @@ in (buildEnv {
>      # patch texmf-dist  -> $TEXMFDIST
>      # patch texmf-local -> $out/share/texmf-local
>      # patch texmf.cnf   -> $TEXMFSYSVAR/web2c/texmf.cnf
> +    # add TEXMFAUXTREES to texmfcnf.lua to support setup hooks

Right: `TEXMFAUXTREES=stuff mtxrun --find-file stuff` confirms that the variable works as intended, provided it's added to `texmfcnf.lua` as in the commit, so we are good with ConTeXt.
