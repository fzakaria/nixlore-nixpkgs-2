From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.poetry: relax xattr version constraint
Date: Sat, 05 Nov 2022 21:03:35 +0000
Message-ID: <198817.rc1014726835@nixpkgs.nixlore.dev>
In-Reply-To: <198817.patch.1ff699ed67e7@nixpkgs.nixlore.dev>
References: <198817@nixpkgs.nixlore.dev> <198817.patch.1ff699ed67e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198817#discussion_r1014726835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -56,6 +56,11 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace 'crashtest = "^0.3.0"' 'crashtest = "*"'
> +  ''
> +  # Track removing the substitution below in https://github.com/python-poetry/poetry/issues/6928
> +  + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace pyproject.toml \

```suggestion
```
Relaxing version constraints in pythonPackages is not worth the comment. Also we want to do this all the time because conditional patching bitrots faster.
