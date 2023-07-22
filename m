From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Sat, 22 Jul 2023 21:04:54 +0000
Message-ID: <240179.rc1271344107@nixpkgs.nixlore.dev>
In-Reply-To: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev> <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#discussion_r1271344107
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
> @@ -11,11 +11,43 @@ stdenv.mkDerivation rec {
> [...]
> +      ln -s ${languageClassifier}/language_classifier   $out/data/libpostal/languageClassifier
> +      ln -s ${libpostalData}/transliteration            $out/data/libpostal/transliteration
> +      ln -s ${libpostalData}/numex                      $out/data/libpostal/numex
> +      ln -s ${libpostalData}/address_expansions         $out/data/libpostal/address_expansions
> +      ln -s ${parser}/address_parser                    $out/data/libpostal/address_parser
> +    '';
> +  };
> +

This should all go in a `let … in` block before `mkDerivation`. If you bind it inside of `mkDerivation`, it gets made available at build time even if not used, and so the data ends up unconditionally downloaded.
