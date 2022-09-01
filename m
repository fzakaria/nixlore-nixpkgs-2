From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treex: Enable more tests
Date: Thu, 01 Sep 2022 22:54:05 +0000
Message-ID: <183961.rc961161999@nixpkgs.nixlore.dev>
In-Reply-To: <183961.patch.29fe749d5996@nixpkgs.nixlore.dev>
References: <183961@nixpkgs.nixlore.dev> <183961.patch.29fe749d5996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183961#discussion_r961161999
X-GitHub-Login: samuela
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

Cool, didn't know about this! Are there docs somewhere?
