From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: warn about use of inherited lib
Date: Sat, 30 Jan 2021 21:12:49 +0000
Message-ID: <111284.rc567319828@nixpkgs.nixlore.dev>
In-Reply-To: <111284.patch.227693ed69a0@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev> <111284.patch.227693ed69a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284#discussion_r567319828
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -152,9 +152,12 @@ let
> [...]
> -      # packages don't have to do that themselves.
> -      inherit lib;
> +      # Slated for deprecation in 21.11
> +      lib = builtins.trace ( "Warning: `stdenv.lib` is deprecated "
> +                           + "and will be removed in the next release. "
> +                           + "Please use `pkgs.lib` instead. "
> +                           + "For more information see https://github.com/NixOS/nixpkgs/issues/108938")
> +                           lib;

```suggestion
      lib = builtins.trace
        ( "Warning: `stdenv.lib` is deprecated and will be removed in the next release."
         + " Please use `pkgs.lib` instead."
         + " For more information see https://github.com/NixOS/nixpkgs/issues/108938")
        lib;
```
I prefer that indentation never depend on the length of identifiers.
