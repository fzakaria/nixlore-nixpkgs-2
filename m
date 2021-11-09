From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-resampler: fix build for aarch64
Date: Tue, 09 Nov 2021 22:07:13 +0000
Message-ID: <145259.rc746083470@nixpkgs.nixlore.dev>
In-Reply-To: <145259.patch.141022744964@nixpkgs.nixlore.dev>
References: <145259@nixpkgs.nixlore.dev> <145259.patch.141022744964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145259#discussion_r746083470
X-GitHub-Login: r-burns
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

I think our cc-wrappper already ignores this:

https://github.com/NixOS/nixpkgs/blob/a0ab6d84ff85a81feb1081fb46acfdc644feb7d6/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L124-L125
