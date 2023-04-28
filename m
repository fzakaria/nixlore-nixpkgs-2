From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hasPythonModule: Deprecate calling with non-derivation
Date: Fri, 28 Apr 2023 21:03:41 +0000
Message-ID: <228791.rc1180818219@nixpkgs.nixlore.dev>
In-Reply-To: <228791.patch.33e23f156ac7@nixpkgs.nixlore.dev>
References: <228791@nixpkgs.nixlore.dev> <228791.patch.33e23f156ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228791#discussion_r1180818219
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -47,9 +47,20 @@ let
> [...]
> +  hasPythonModule = drv:
> +    let
> +      isDrv = lib.isDerivation drv;
> +      result = drv?pythonModule && drv.pythonModule == python;
> +    in
> +      lib.warnIfNot
> +        isDrv
> +        "Calling hasPythonModule with a ${builtins.typeOf drv} instead of a deprecation is deprecated"

```suggestion
        "Calling hasPythonModule with a ${builtins.typeOf drv} instead of a derivation is not supported"
```
