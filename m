From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-sdk: remove samples
Date: Sun, 31 May 2020 05:06:45 +0000
Message-ID: <89223.rc432910296@nixpkgs.nixlore.dev>
In-Reply-To: <89223.patch.4983263166a9@nixpkgs.nixlore.dev>
References: <89223@nixpkgs.nixlore.dev> <89223.patch.4983263166a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89223#discussion_r432910296
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -11,11 +11,19 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      libdrm libva libpciaccess libX11 libXau libXdmcp libpthreadstubs
>    ];
> +  checkInputs = [ gtest ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SAMPLES=OFF"
> +    "-DBUILD_TESTS=${if doCheck then "ON" else "OFF"}"

I'm up to keeping this line on the other hand.
