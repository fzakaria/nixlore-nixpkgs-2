From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.owslib: 0.27.2 -> 0.28.0
Date: Wed, 22 Feb 2023 15:38:03 +0000
Message-ID: <217498.rc1114522052@nixpkgs.nixlore.dev>
In-Reply-To: <217498.patch.f4f3680df62a@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev> <217498.patch.f4f3680df62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498#discussion_r1114522052
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
> @@ -1,28 +1,70 @@
> [...]
>    };
>  
> -  # as now upstream https://github.com/geopython/OWSLib/pull/824
>    postPatch = ''
> -    substituteInPlace requirements.txt \
> -      --replace 'pyproj ' 'pyproj #'
> +    substituteInPlace tox.ini \
> +      --replace " --doctest-modules --doctest-glob 'tests/**/*.txt' --cov-report term-missing --cov owslib" ""

```suggestion
    sed -i "/^addopts/d" tox.ini
```
