From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 18:56:41 +0000
Message-ID: <234651.rc1209512443@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209405611@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209405611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209512443
X-GitHub-Login: ShamrockLee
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

> This feels too custom or repeated (not sure yet which). Does this add `mkDerivation`-like fixpoint logic at the python attrs level?

I personally prefer passing most of the attributes into `mkDerivation`, encourage the use of `overrideAttrs` and gradually deprecates `overridePythonAttrs` as well as other builder-specific override methods.

That will be a mass rebuild, so I just work around the `makeOverridablePythonPackage` obstacle in order to demonstrate the possibility to add the recursive attributes support without rebuild.
