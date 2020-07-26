From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Danish dictionary
Date: Sun, 26 Jul 2020 14:25:16 +0000
Message-ID: <93651.rc460534020@nixpkgs.nixlore.dev>
In-Reply-To: <93651.rc460519055@nixpkgs.nixlore.dev>
References: <93651@nixpkgs.nixlore.dev> <93651.rc460519055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93651#discussion_r460534020
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -754,4 +753,33 @@ in rec {
> [...]
> +    unpackCmd = ''
> +      unzip $src ${dictFileName}.dic ${dictFileName}.aff ${readmeFile} -d ${dictFileName}
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      description = "Hunspell dictionary for Danish (Denmark) from Stavekontrolden";
> +      homepage = "https://stavekontrolden.dk";
> +      license = with stdenv.lib.licenses; [ gpl2 lgpl21 mpl11 ];

Looks like the previous versions were correct according to https://github.com/jeppebundsgaard/stavekontrolden/blob/c41925e71bde3d68cbcb27b64b9e2f521516040f/dictionaries/da_DK/oxt-files/README_da_DK.txt, just needed `Only` appended.
