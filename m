From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Thu, 13 Apr 2023 00:18:41 +0000
Message-ID: <206763.rc1164794566@nixpkgs.nixlore.dev>
In-Reply-To: <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1164794566
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -109,39 +115,46 @@ let
> [...]
> +    urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz") urlPrefixes;
>      hash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
>    };
>  
> -  tlpdb-nix = runCommand "tlpdb.nix" {
> -    inherit tlpdb;
> +  tlpdbNix = runCommand "tlpdb.nix" {
> +    inherit tlpdbxz;

Before calling this fully done: how do I hide this from [search.nixos.org](https://search.nixos.org/packages?channel=unstable&query=tlpdb)? It's ugly!
