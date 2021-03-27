From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Sat, 27 Mar 2021 01:06:57 +0000
Message-ID: <117614.rc602647438@nixpkgs.nixlore.dev>
In-Reply-To: <117614.rc602109514@nixpkgs.nixlore.dev>
References: <117614@nixpkgs.nixlore.dev> <117614.rc602109514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614#discussion_r602647438
X-GitHub-Login: SuperSandro2000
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

```
======= 2 failed, 98 passed, 6 skipped, 1 xfailed, 185 errors in 38.98s ========
```

Basically all failing tests fail with ``RuntimeError: slapd exited before opening port``.
