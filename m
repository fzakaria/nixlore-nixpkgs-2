From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sun, 23 Apr 2023 17:32:08 +0000
Message-ID: <227803.rc1174617000@nixpkgs.nixlore.dev>
In-Reply-To: <227803.rc1174591043@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.rc1174591043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1174617000
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -35,11 +37,8 @@ let
> [...]
>  
> -  texmfroot = (buildEnv {
> -    name = "${name}-texmfroot";
> -
> -    # the 'non-relocated' packages must live in $TEXMFROOT/texmf-dist (e.g. fmtutil, updmap look for perl modules there)
> -    extraPrefix = "/texmf-dist";
> +  texmfdist = (buildEnv {
> +    name = "${name}-texmfdist";

Yes, it's a partial reversal: we still build a TEXMFROOT, but we need separate `buildEnv`'s for TEXMFDIST and the `tlpkg` directory. So `texmfdist` goes back to what it was before and `texmfroot` becomes the other derivation below.
