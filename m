From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Sat, 01 Oct 2022 19:00:01 +0000
Message-ID: <186633.rc985133377@nixpkgs.nixlore.dev>
In-Reply-To: <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r985133377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -85,7 +90,19 @@ buildPythonPackage rec {
>      "spacy"
>    ];
>  
> -  passthru.tests.annotation = callPackage ./annotation-test { };
> +  passthru = {
> +    updateScript = writeScript "update-spacy" ''
> +    #!${stdenv.shell}
> +    set -o errexit

```suggestion
    set -eou pipefail
```
