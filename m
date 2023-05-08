From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitscheme: use texinfo6
Date: Mon, 08 May 2023 23:59:56 +0000
Message-ID: <230642.rc1187996232@nixpkgs.nixlore.dev>
In-Reply-To: <230642.rc1187919800@nixpkgs.nixlore.dev>
References: <230642@nixpkgs.nixlore.dev> <230642.rc1187919800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230642#discussion_r1187996232
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15739,7 +15739,10 @@ with pkgs;
>    mitama-cpp-result = callPackage ../development/libraries/mitama-cpp-result { };
>  
>    mitscheme = callPackage ../development/compilers/mit-scheme
> -    { texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; }; };
> +    {
> +      texLive = texlive.combine { inherit (texlive) scheme-small epsf texinfo; };
> +      texinfo = texinfo6;

It looks like texlive has only one version of texinfo: https://github.com/nixos/nixpkgs/blob/edefe53eaaa277c8b5f9598b912f13690f7274de/pkgs/tools/typesetting/tex/texlive/tlpdb.nix#L36105-L36111
