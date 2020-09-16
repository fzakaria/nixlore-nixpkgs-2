From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add darwin compatibility
Date: Wed, 16 Sep 2020 06:35:53 +0000
Message-ID: <98057.rc489196112@nixpkgs.nixlore.dev>
In-Reply-To: <98057.patch.3a5b71b76e6a@nixpkgs.nixlore.dev>
References: <98057@nixpkgs.nixlore.dev> <98057.patch.3a5b71b76e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98057#discussion_r489196112
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
> @@ -11,7 +12,13 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  buildInputs = [ boost ffmpeg ];
> +  darwinInputs = [

`darwinInputs` should not be declared in the scope of `stdenv.mkDerivation`, those declarations are passed to the build as environment variables, so declaring this here would make the darwinInputs a build dependency for all platforms.

Declare it in a `let...in` statement, or replace line 21 with `lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [Accelerate CoreGraphics CoreVideo zlib]);`.
