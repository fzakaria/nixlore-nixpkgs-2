From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Mon, 17 Jul 2023 16:18:42 +0000
Message-ID: <243298.rc1265601515@nixpkgs.nixlore.dev>
In-Reply-To: <243298.rc1265581515@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.rc1265581515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1265601515
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -1,65 +1,146 @@
> [...]
> +, qtx11extras
>  , nixosTests
> +, darwin
>  }:
>  
> -mkDerivation rec {
> +let
> +  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

> Do you need the `stdenv'` at all if the package is `apple_sdk_11_0.callPackage`?

The `portaudio` package is not defined using `darwin.apple_sdk_11_0.callPackage` if that's what you meant. How these things should be composed is discussed in general in https://github.com/NixOS/nixpkgs/issues/242666 .
