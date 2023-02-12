From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 12:39:29 +0000
Message-ID: <213896.rc1103795481@nixpkgs.nixlore.dev>
In-Reply-To: <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.patch.84bde7965476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1103795481
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -12,10 +12,10 @@ mkDerivation rec {
> [...]
>  
>    # Remove this once new version of agda-categories is released which
> -  # directly references standard-library-1.7.1
> +  # directly references standard-library-1.7.2
>    postPatch = ''
>      substituteInPlace agda-categories.agda-lib \
> -      --replace 'standard-library-1.7' 'standard-library-1.7.1'
> +      --replace 'standard-library-1.7' 'standard-library-1.7.2'

Agda's [version matching system](https://agda.readthedocs.io/en/latest/tools/package-system.html#version-numbers) is somewhat insane: there's no middle ground between "no version constraint" and "exact match down to patch". In order to avoid having to change this with every standard-library update I think we should drop the constraint altogether:

```suggestion
      --replace 'standard-library-1.7' 'standard-library'
```

But beware that the left hand side changes in later versions of agda-categories, so we really want something like

```sh
sed -Ei 's/standard-library-[0-9.]+/standard-library/' agda-categories.agda-lib
```

Maybe even convince upstream to drop the constraint.

Updating agda-categories will take some work anyway, from what I can tell (Everything.agda has to be generated, which seems to involve git).
