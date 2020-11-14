From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Separate AdobeBlank-Regular.ttf from google-fonts package, moved to google-fonts.adobeBlank
Date: Sat, 14 Nov 2020 08:42:58 +0000
Message-ID: <103779.rc523394872@nixpkgs.nixlore.dev>
In-Reply-To: <103779.patch.c39f4075532c@nixpkgs.nixlore.dev>
References: <103779@nixpkgs.nixlore.dev> <103779.patch.c39f4075532c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103779#discussion_r523394872
X-GitHub-Login: jtojnar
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

Maybe we could add `outputs = [ "out" "adobeBlank" ];` after the version attribute and use `moveToOutput share/fonts/truetype/something.ttf "$adobeBlank"` where `something.ttf` are the file names of Adobe Blank font files in `installPhase`.

That way it will not be installed by default but interested people will still be able to install it using `google-fonts.adobeBlank`.
