From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.spacy: fix build
Date: Sat, 20 Jun 2020 15:38:39 +0000
Message-ID: <91152.rc443139749@nixpkgs.nixlore.dev>
In-Reply-To: <91152.patch.916330f28eda@nixpkgs.nixlore.dev>
References: <91152@nixpkgs.nixlore.dev> <91152.patch.916330f28eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91152#discussion_r443139749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -54,9 +54,15 @@ buildPythonPackage rec {
> [...]
> 
>    postPatch = ''
> -    substituteInPlace setup.cfg --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
> +    substituteInPlace setup.cfg \
> +      --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<2.1.0" \
> +      --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<1.3.0" \
> +      --replace "srsly>=1.0.2,<1.1.0" "srsly>=1.0.2,<2.1.0" \
> +      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"

so we don't have to revisit this as often
```suggestion
    substituteInPlace setup.cfg \
      --replace "catalogue>=0.0.7,<1.1.0" "catalogue>=0.0.7,<3.0" \
      --replace "plac>=0.9.6,<1.2.0" "plac>=0.9.6,<2.0" \
      --replace "srsly>=1.0.2,<1.1.0" "srsly>=1.0.2,<3.0" \
      --replace "thinc==7.4.1" "thinc>=7.4.1,<8"
```
