From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sun, 01 Oct 2023 02:57:49 +0000
Message-ID: <258152.rc1342049624@nixpkgs.nixlore.dev>
In-Reply-To: <258152.rc1341973032@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev> <258152.rc1341973032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#discussion_r1342049624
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

Done! But I am not sure whether spotdl works without numpy; previous experience https://github.com/NixOS/nixpkgs/pull/137296#pullrequestreview-751646500 seems to suggest it doesn't. I will try to build locally and see how it goes.
