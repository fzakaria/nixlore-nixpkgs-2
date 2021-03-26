From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Fri, 26 Mar 2021 09:07:08 +0000
Message-ID: <117614.rc602118922@nixpkgs.nixlore.dev>
In-Reply-To: <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.patch.24aec905fbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602118922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap/default.nix b/pkgs/development/python-modules/ldap/default.nix
> @@ -13,18 +13,23 @@ buildPythonPackage rec {
> [...]
> -
> -    py.test
> +  '' + (if isPy27 || isPyPy then ''
> +    ${pytest}/bin/py.test
> +  '' else ''
> +    python -bb -Werror -m unittest discover -v -s Tests -p 't_*'
> +  '') + ''
> +    runHook postCheck

```suggestion
  '';
  
  checkPhase = if isPy27 || isPyPy then null else ''
    runHook preCheck
    ${python.interpreter} -bb -Werror -m unittest discover -v -s Tests -p 't_*'
    runHook postCheck
```
