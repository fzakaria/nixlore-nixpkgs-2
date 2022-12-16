From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 13:55:31 +0000
Message-ID: <206284.rc1050783946@nixpkgs.nixlore.dev>
In-Reply-To: <206284.rc1050535903@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev> <206284.rc1050535903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#discussion_r1050783946
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -65,13 +65,12 @@ stdenv.mkDerivation rec {
>      harfbuzz
>      icu
>      fontconfig
> +    libarchive
>      libiconv
> +    poppler_utils

The `poppler_utils` package was previously only noted for use for checks and hence part of `checkInputs`, but it is also used while building the manual. I'm actually surprised that wasn't blocking the build in the first place, bu I suppose `checkInputs` were being supplied up front so the mistake was not caught. If (per other comments) we decide to not build the manual that can be moved back to `checkInputs`.
