From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Mon, 01 Mar 2021 14:32:15 +0000
Message-ID: <114657.rc584756945@nixpkgs.nixlore.dev>
In-Reply-To: <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev> <114657.patch.d3c32a980b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#discussion_r584756945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -11,25 +11,24 @@ let noweb = stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ groff ] ++ lib.optionals (!isNull icon-lang) [ icon-lang ];
> +  buildInputs = [ nawk ];
>  
>    preBuild = ''
>      mkdir -p "$out/lib/noweb"
>      cd src
> +    substituteInPlace Makefile --replace 'strip' '${stdenv.cc.targetPrefix}strip'

This belongs more into postPatch.
