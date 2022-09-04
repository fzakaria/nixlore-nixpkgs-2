From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 04 Sep 2022 16:17:03 +0000
Message-ID: <184511.rc962338288@nixpkgs.nixlore.dev>
In-Reply-To: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r962338288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +
> +  postPatch = ''
> +    # The package seems to work with pyee 9 as well, which is what nixpkgs has packaged.
> +    substituteInPlace meta.yaml --replace "- pyee ==8.1.0" ""
> +    substituteInPlace setup.py \
> +        --replace '"pyee==8.1.0",' "" \
> +        --replace '"setuptools-scm==6.3.2",' "" \
> +        --replace '"websockets==10.1",' ""

```suggestion
    # The package seems to work with pyee 9 as well, which is what nixpkgs has packaged.
    substituteInPlace meta.yaml --replace "- pyee ==8.1.0" ""
    substituteInPlace setup.py \
        --replace '==' ">="
```
What is meta.yaml and why do we need to patch both?

Also we should not completely remove the requirement unless we truly do not need/want that package and then we should use sed with a wildcard in case the version gets bumped.
