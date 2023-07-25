From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 09:54:37 +0000
Message-ID: <245322.rc1273293738@nixpkgs.nixlore.dev>
In-Reply-To: <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273293738
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -398,7 +403,10 @@ let
>    # Example:
>    #   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
>    #   validity = checkMeta.assertValidity { inherit meta attrs; };
> -  commonMeta = { validity, attrs, pos ? null, references ? [ ] }:
> +  commonMeta = { validity, attrs, pos ? null, references ? [ ]
> +               , referencesOnBuild ? [ ]
> +               , referencesOnHost ? [ ]
> +               }:

```suggestion
  commonMeta =
    { validity
    , attrs
    , pos ? null
    , references ? [ ]
    , referencesOnBuild ? [ ]
    , referencesOnHost ? [ ]
    }:
```

I usually try not to nit too much on code style until RFC 101 solves this once and for all, but vertical alignment like that is a tough sell
