From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 01 Oct 2022 21:43:30 +0000
Message-ID: <191532.rc985147968@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r985147968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    # See https://github.com/TandoorRecipes/recipes/issues/2043
> +    mkdir cookbook/static/themes/maps/
> +    touch cookbook/static/themes/maps/style.min.css.map
> +    touch cookbook/static/themes/bootstrap.min.css.map
> +    touch cookbook/static/css/bootstrap-vue.min.css.map
> +
> +    ${python.interpreter} manage.py collectstatic_js_reverse
> +    ${python.interpreter} manage.py collectstatic

```suggestion
    ${python.pythonForBuild.interpreter} manage.py collectstatic_js_reverse
    ${python.pythonForBuild.interpreter} manage.py collectstatic
```
I think we need that for cross.
