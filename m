From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 12:34:10 +0000
Message-ID: <239969.rc1246558357@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1246521475@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1246521475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1246558357
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_TESTS=ON" ];
> +  cmakeFlags = [
> +    "-DBUILD_TESTS=${if (doCheck && stdenv.hostPlatform == stdenv.buildPlatform) then "ON" else "OFF"}"

> `finalAttrs.doCheck`

Are you sure that `buildPythonPackage` is capable of getting a function and not an attribute set? Like `stdenv.mkDerivation`? It doesn't, at least according to `git grep`...
