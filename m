From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 20:31:04 +0000
Message-ID: <251434.rc1306125200@nixpkgs.nixlore.dev>
In-Reply-To: <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306125200
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -145,6 +145,7 @@ in (buildEnv {
>      # patch texmf-dist  -> $TEXMFDIST
>      # patch texmf-local -> $out/share/texmf-local
>      # patch texmf.cnf   -> $TEXMFSYSVAR/web2c/texmf.cnf
> +    # add TEXMFAUXTREES to texmfcnf.lua to support setup hooks

Have you tested whether that works? If I remember correctly, ConTeXt only uses its file database for lookups and doesn't do filesystem searching.
