From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 17 May 2021 23:37:58 +0000
Message-ID: <120479.rc633932600@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r633932600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  # pangocairo is part of normal cairo-package, so remove corresponding deps
> +  # from setup.py
> +  postPatch =''
> +    substituteInPlace setup.py --replace \
> +    "\"pangocairo-1.0\"," ""
> +
> +    substituteInPlace setup.py --replace \
> +    "_pkg_config = PKG_CONFIG(\"pangocairo\")" "_pkg_config = PKG_CONFIG(\"pango\")"

```suggestion
    substituteInPlace setup.py \
      --replace "\"pangocairo-1.0\"," "" \
      --replace "_pkg_config = PKG_CONFIG(\"pangocairo\")" "_pkg_config = PKG_CONFIG(\"pango\")"
```
