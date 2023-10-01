From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sun, 01 Oct 2023 03:07:08 +0000
Message-ID: <258152.rc1342051950@nixpkgs.nixlore.dev>
In-Reply-To: <258152.rc1341973032@nixpkgs.nixlore.dev>
References: <258152@nixpkgs.nixlore.dev> <258152.rc1341973032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152#discussion_r1342051950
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

I can confirm that spotdl builds fine on https://github.com/NixOS/nixpkgs/commit/c227dfeee8bb5941efe5c17cf9673c6e90a628a6. Maybe the issue is now resolved.
