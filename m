From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 15:20:57 +0000
Message-ID: <234651.rc1209405611@nixpkgs.nixlore.dev>
In-Reply-To: <234651.r1449421826@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.r1449421826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209405611
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,24 +14,31 @@ let
> [...]
>      in
>        if builtins.isAttrs result then result
>        else if builtins.isFunction result then {
>          overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
>          __functor = self: result;
>        }
> -      else result;
> +      else result);

This feels too custom or repeated (not sure yet which). Does this add `mkDerivation`-like fixpoint logic at the python attrs level?

I believe we should merge the python attrs level into the mkDerivation attrs, so that the interface and implementation become simpler. Having multiple levels of overriding has a huge complexity cost, so getting rid of an unnecessary level would be a huge win. We'd get rid of `overridePythonAttrs` and all the user facing complexity, implementation complexity and bugs that come with it.

The python-specific attrs can *almost* be implemented as an "overlay" on the `mkDerivation` arguments. When I tried this, I think only like 3 attributes had the same name but a slightly different meaning. That made it a breaking change, but migrating those attributes is feasible and would vastly simplify the python/mkDerivation wiring.
