From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Wed, 29 Jun 2022 14:44:07 +0000
Message-ID: <178869.rc909877012@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r909877012
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
>      ln $out/lib/libcurl${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libcurl-gnutls${stdenv.hostPlatform.extensions.sharedLibrary}.4.4.0
>    '';
>  
> -  passthru = {
> +  passthru = let
> +    useThisCurl = attr: attr.override { curl = finalAttrs.finalPackage; };

@risicle https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1113568253
> The biggest problem I see with this though, is that fails to properly deal with a package's numerous variants because of the self-referential problems passthru.tests

with `finalAttrs.finalPackage` that issue has been solved
