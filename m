From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 13:39:45 +0000
Message-ID: <117614.rc602301254@nixpkgs.nixlore.dev>
In-Reply-To: <117614.rc602109514@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.rc602109514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602301254
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap/default.nix b/pkgs/development/python-modules/ldap/default.nix
> @@ -13,18 +13,23 @@ buildPythonPackage rec {
> [...]
> +    ${pytest}/bin/py.test
> +  '' else ''
> +    python -bb -Werror -m unittest discover -v -s Tests -p 't_*'
> +  '') + ''
> +    runHook postCheck
>    '';
>  
>    doCheck = !stdenv.isDarwin;

Which part? I don’t follow the question.

I was able to confirm that (for reasons I did not look into) the tests pass with pytest with python<3.9, but fail with pytest (and pass with this method of running them) for python3.9.  :shrug:
