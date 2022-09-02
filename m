From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treex: Enable more tests
Date: Fri, 02 Sep 2022 08:06:39 +0000
Message-ID: <183961.rc961401978@nixpkgs.nixlore.dev>
In-Reply-To: <183961.rc961161999@nixpkgs.nixlore.dev>
References: <183961@nixpkgs.nixlore.dev> <183961.rc961161999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183961#discussion_r961401978
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
> @@ -31,15 +34,16 @@ buildPythonPackage rec {
> [...]
>    # treex. See https://github.com/cgarciae/treex/issues/68.
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace 'rich = "^11.2.0"' 'rich = "*"' \
> -      --replace 'treeo = "^0.0.10"' 'treeo = "*"' \
> -      --replace 'certifi = "^2021.10.8"' 'certifi = "*"'
> -  '';
> +  pythonRelaxDeps = [

I found this one https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md :)
