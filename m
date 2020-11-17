From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 23:06:12 +0000
Message-ID: <104009.rc525584793@nixpkgs.nixlore.dev>
In-Reply-To: <104009.patch.ec0483b2b910@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev> <104009.patch.ec0483b2b910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#discussion_r525584793
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -27,14 +27,23 @@ let
> [...]
>      buildPhase = ''
>        ${python.pythonForBuild.interpreter} bootstrap.py
>        ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
> +
> +      # Here we untar the sdist and retar it in order to control the timestamps
> +      # of all the files included
> +      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/
> +      tar -czf dist/${name} -C dist/ --mtime='1970-01-01' ${pname}-${version}.post0

Same as above:

```suggestion
      tar -czf dist/${name} -C dist/ --mtime="@$SOURCE_DATE_EPOCH"  ${pname}-${version}.post0
```
