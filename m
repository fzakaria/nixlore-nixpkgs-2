From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Sat, 25 Dec 2021 11:45:34 +0000
Message-ID: <151909.rc775133807@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774891197@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774891197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775133807
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4019,7 +4019,16 @@ in {
>  
>    jax = callPackage ../development/python-modules/jax { };
>  
> -  jaxlib = callPackage ../development/python-modules/jaxlib { };
> +  jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
> +
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +    cudaSupport = pkgs.config.cudaSupport or false;

In this case I believe the original is correct.
```
    cudaSupport = pkgs.config.cudaSupport or false;
```

The `pkgs.config` set is not expected to contain configuration for all keys. The failure in the checks is trying to read from `pkgs.config`, which is likely empty or close to empty.

> It's not always true that `x or false == x`. If x is `undefined`/`null` then the result of this is `false`.

This is true in some languages, but nix has two distinct operators. `||`, which only works on booleans (so, `null || false` is an error), and the defaulting `or`, which is for providing defaults for absent keys in a set and only works in attribute lookups. There’s a mention of it in the [documentation for Set](https://nixos.org/manual/nix/stable/expressions/language-values.html#sets), but it’s not super clear.

```
nix-repl> null || false
error: value is null while a Boolean was expected, at (string):1:1

nix-repl> {}.a or "default"
"default"

nix-repl> { a = null; }.a or "default"
null

nix-repl> { a = false; }.a or "default"
false

nix-repl> true or false
error: undefined variable 'or' at (string):1:1
```
