From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 13 Jul 2023 14:53:59 +0000
Message-ID: <239969.rc1262682406@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1262658601@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1262658601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1262682406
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

> Is this a common pattern? Do we want to implicitly disable `doCheck` at the derivation level, rather than require the caller to disable `doCheck` and fail if they didn't?

`cmake`'s setup-hook already performs a similar logic:

https://github.com/nixos/nixpkgs/blob/bec27fabee7ff51a4788840479b1730ed1b64427/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L106-L108

It's just that specifically this package chose a different naming for the cmake flag that controls the tests build - `BUILD_TESTS` vs `BUILD_TESTING`.
