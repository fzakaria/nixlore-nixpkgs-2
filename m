From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-resampler: fix build for aarch64
Date: Wed, 10 Nov 2021 01:30:29 +0000
Message-ID: <145259.rc746177598@nixpkgs.nixlore.dev>
In-Reply-To: <145259.rc746083470@nixpkgs.nixlore.dev>
References: <145259@nixpkgs.nixlore.dev> <145259.rc746083470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145259#discussion_r746177598
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/zita-resampler/default.nix b/pkgs/development/libraries/audio/zita-resampler/default.nix
> @@ -15,7 +15,10 @@ stdenv.mkDerivation rec {
>  
>    patchPhase = ''
>      cd source
> -    sed -e "s@ldconfig@@" -i Makefile
> +    substituteInPlace Makefile \
> +      --replace 'ldconfig' "" \
> +      --replace '-march=native' "" \

Oh good.
