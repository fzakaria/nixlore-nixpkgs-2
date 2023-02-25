From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Sat, 25 Feb 2023 19:49:48 +0000
Message-ID: <215176.rc1117968664@nixpkgs.nixlore.dev>
In-Reply-To: <215176.patch.7ceec33873bf@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev> <215176.patch.7ceec33873bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#discussion_r1117968664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
> @@ -27,16 +30,21 @@ let
> [...]
> -        ++ lib.optionals (lang == "ru") [ pymorphy2 ]
> +        ++ lib.optionals (lang == "ru") [ pymorphy3 ]
> +        ++ lib.optionals (lang == "uk") [ pymorphy3 pymorphy3-dicts-uk ]
> +        ++ lib.optionals (lang == "zh") [ spacy-pkuseg ]
>          ++ lib.optionals (pname == "fr_dep_news_trf") [ sentencepiece ];
>  
> -      postPatch = lib.optionalString (pname == "fr_dep_news_trf") ''
> +      postPatch = lib.optional requires-protobuf ''

```suggestion
      postPatch = lib.optionalString requires-protobuf ''
```
