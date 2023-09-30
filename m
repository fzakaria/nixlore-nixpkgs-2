From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sat, 30 Sep 2023 16:59:01 +0000
Message-ID: <258152.rc1341987371@nixpkgs.nixlore.dev>
In-Reply-To: <258152.rc1341973032@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev> <258152.rc1341973032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#discussion_r1341987371
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
> @@ -59,7 +59,9 @@ in python.pkgs.buildPythonApplication rec {
>      soundcloud-v2
>      bandcamp-api
>      setuptools # for pkg_resources
> -  ] ++ python-slugify.optional-dependencies.unidecode;
> +  ] ++ python-slugify.optional-dependencies.unidecode
> +    ++ rapidfuzz.optional-dependencies.full;
> +    # https://github.com/NixOS/nixpkgs/pull/137296#pullrequestreview-751646500

> spotdl does not require the full feature of rapidfuzz and also does not mention numpy in any way. I am confused why it is required at all.

I am also confused! I am not a spotdl user myself, so I am only making this change to not break spotdl.
