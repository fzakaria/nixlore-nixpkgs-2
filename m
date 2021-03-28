From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 17:12:35 +0000
Message-ID: <117895.rc602904941@nixpkgs.nixlore.dev>
In-Reply-To: <117895.rc602903956@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.rc602903956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r602904941
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -12,7 +13,17 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
>  
> -  buildInputs = [ oniguruma ];
> +  # inspired by app-misc/jq/jq-1.6-r3.ebuild from Gentoo
> +  postPatch = ''
> +    rm -fr ./modules/oniguruma

Not important, but I prefer it this way. This way I can be sure that build system does not use vendored version of oniguruma.
