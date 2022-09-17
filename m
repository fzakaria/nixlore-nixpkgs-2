From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 19:32:10 +0000
Message-ID: <191532.rc973620338@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973611398@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973611398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973620338
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest
> +    responses
> +  ];
> +
> +  disabledTestPaths = [
> +    # Import errors in this file

```
templates/test_scraper.py:1: in <module>
    from recipe_scrapers.template import Template
E   ModuleNotFoundError: No module named 'recipe_scrapers.template'
```
IIUC there is some `PYTHONPATH` shenanigans happening in upstream's tests, since what it calls `recipe_scrapers` looks to be the file at `templates/scraper.py` ([here](https://github.com/hhursev/recipe-scrapers/blob/3a3d2fdde8c5d3eedeb62894f509f2f69ca4ab9c/templates/scraper.py)).
