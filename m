From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haunt: fix Guile load paths
Date: Sat, 01 May 2021 01:54:14 +0000
Message-ID: <121341.rc624359309@nixpkgs.nixlore.dev>
In-Reply-To: <121341.rc624340151@nixpkgs.nixlore.dev>
References: <121341@nixpkgs.nixlore.dev> <121341.rc624340151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121341#discussion_r624359309
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haunt/default.nix b/pkgs/applications/misc/haunt/default.nix
> @@ -27,10 +27,22 @@ stdenv.mkDerivation rec {
>      guile-reader
>    ];
>  
> -  postInstall = ''
> -    wrapProgram $out/bin/haunt \
> -      --prefix GUILE_LOAD_PATH : "$out/share/guile/site:${guile-commonmark}/share/guile/site:${guile-reader}/share/guile/site" \

The build inputs are added to the load paths by [Guile's setup hook](https://github.com/NixOS/nixpkgs/blob/bd64a6221f18a24c79b879c0441f4420f0f2d47e/pkgs/development/interpreters/guile/setup-hook-2.2.sh), so we can just prepend Haunt's path to those.
