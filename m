From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 2.3.4 -> 2.3.5
Date: Sun, 13 Dec 2020 08:03:54 +0000
Message-ID: <106731.rc541871942@nixpkgs.nixlore.dev>
In-Reply-To: <106731.rc541673918@nixpkgs.nixlore.dev>
References: <106731@nixpkgs.nixlore.dev> <106731.rc541673918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106731#discussion_r541871942
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -56,16 +56,16 @@ buildPythonPackage rec {
> [...]
>      substituteInPlace setup.cfg \
> -      --replace "blis>=0.4.0,<0.5.0" "blis>=0.4.0,<1.0" \
> +      --replace "blis>=0.4.0,<0.8.0" "blis>=0.4.0,<1.0" \
>        --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<3.0" \
>        --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<2.0" \
>        --replace "srsly>=1.0.2,<1.1.0" "srsly>=1.0.2,<3.0" \
> -      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
> +      --replace "thinc>=7.4.1,<7.5.0" "thinc>=7.4.1,<8"

I can see the arguments on both sides. But as a maintainer, I'd prefer to check compatibility upstream if thinc (or any of the other dependencies) has a new major version, than possibly silently failing (since we cannot run the regular unit tests and instead rely on the single `passthru.tests` test).

Moreover, thinc should not be updated without taking spaCy into consideration anyway. spaCy is the only downstream package that uses it, so thinc is in nixpkgs for spaCy.
