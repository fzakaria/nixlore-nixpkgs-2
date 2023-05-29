From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 15:58:59 +0000
Message-ID: <234651.rc1209435554@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1209405611@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1209405611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209435554
X-GitHub-Login: FRidh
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

With same names that is generally speaking because the Python builder will extend the lists with some "defaults". That's really the only value of the custom builder over just plain hooks.
