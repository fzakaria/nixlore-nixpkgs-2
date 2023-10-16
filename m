From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.getExe': check arguments
Date: Mon, 16 Oct 2023 14:26:53 +0000
Message-ID: <260971.rc1360750193@nixpkgs.nixlore.dev>
In-Reply-To: <260971.rc1360708534@nixpkgs.nixlore.dev>
References: <260971@nixpkgs.nixlore.dev> <260971.rc1360708534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971#discussion_r1360750193
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -162,5 +162,10 @@ rec {
>         getExe' pkgs.imagemagick "convert"
>         => "/nix/store/5rs48jamq7k6sal98ymj9l4k2bnwq515-imagemagick-7.1.1-15/bin/convert"
>    */
> -  getExe' = x: y: "${lib.getBin x}/bin/${y}";
> +  getExe' = x: y:
> +    if !lib.isDerivation x
> +    then throw "\"${x}\" is not a derivation"

> This should be checked in the `getExe` function instead.

Why? `getExe'` can be used standalone too. That was actually my main use case when I added this function in https://github.com/NixOS/nixpkgs/pull/248895
