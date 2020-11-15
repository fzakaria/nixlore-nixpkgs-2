From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Separate AdobeBlank-Regular.ttf from google-fonts package, moved to google-fonts.adobeBlank
Date: Sun, 15 Nov 2020 01:43:55 +0000
Message-ID: <103779.rc523593238@nixpkgs.nixlore.dev>
In-Reply-To: <103779.rc523394872@nixpkgs.nixlore.dev>
References: <103779@nixpkgs.nixlore.dev> <103779.rc523394872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103779#discussion_r523593238
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -30,7 +30,11 @@ stdenv.mkDerivation {
> [...]
>        ofl/mavenpro/*.ttf \
>        ofl/muli/*.ttf \
> -      ofl/oswald/*.ttf
> +      ofl/oswald/*.ttf \
> +
> +    # This abomination of a font causes crashes with `libfontconfig',
> +    # It has an absurd number of symbols
> +    rm -r ofl/adobeblank/

I tried using `moveToOutput` during `installPhase`, but it wasn't working as expected.
I went ahead and did it the ol' fashioned way.

`rm` was necessary to prevent the font from being installed to `$out`.

I have tested `google-fonts` and `google-fonts.adobeBlank`, and they work as expected.
