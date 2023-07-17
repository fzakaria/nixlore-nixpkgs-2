From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Mon, 17 Jul 2023 16:40:48 +0000
Message-ID: <243298.rc1265632919@nixpkgs.nixlore.dev>
In-Reply-To: <243298.rc1265581515@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.rc1265581515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1265632919
X-GitHub-Login: reckenrode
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

portaudio uses Qt’s `callPackage`, which doens’t appear to provide the 11.0 SDK stdenv.

> the implementation is already doing this

Only if you use `darwin.apple_sdk_11_0.callPackage`. The 11.0 SDK stdenv itself is not defined conditionally (except to pass through the existing 11.0 SDK stdenv on aarch64-darwin).
