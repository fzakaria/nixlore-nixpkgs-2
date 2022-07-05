From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: fix build on aarch64-darwin
Date: Tue, 05 Jul 2022 07:01:56 +0000
Message-ID: <180194.rc913451003@nixpkgs.nixlore.dev>
In-Reply-To: <180194.rc913424841@nixpkgs.nixlore.dev>
References: <180194@nixpkgs.nixlore.dev> <180194.rc913424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180194#discussion_r913451003
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation rec {
>      "--enable-shared"
>    ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    "-std=gnu89"

Indeed. Thanks!
