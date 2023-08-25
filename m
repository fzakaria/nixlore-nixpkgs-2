From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 00:21:12 +0000
Message-ID: <251240.rc1304992009@nixpkgs.nixlore.dev>
In-Reply-To: <251240.rc1304988452@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev> <251240.rc1304988452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#discussion_r1304992009
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -30,6 +32,10 @@ buildPythonPackage rec {
>      ./skip-tests.patch
>    ];
>  
> +  nativeBuildInputs = [
> +    poetry-core

The `pyproject.toml` build uses poetry-core instead of setuptools ([defined on these lines](https://github.com/JessicaTegner/pypandoc/blob/v1.10/pyproject.toml#L39)). I chose to switch to it because the old setuptools build has some unnecessary dependencies (such as pip) in its setup_requires section. I'm not too sure why there are still two different ways to build the package.
