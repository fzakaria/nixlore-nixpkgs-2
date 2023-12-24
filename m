From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 12:49:48 +0000
Message-ID: <246923.rc1435820399@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1435820399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -5,59 +5,191 @@ let
> [...]
>  
> -in {
> +  toMandocOutput = output: lib.concatLines (
> +    lib.mapAttrsToList
> +      (
> +        name: value:
> +          if lib.isString value then "output ${name} ${value}"
> +          else if lib.isInt value || lib.isPath value then "output ${name} ${builtins.toString value}"

`lib.types.path` can either be a path value or a string that contains a (absolute) path (so not equivalent to `isPath`). For path values, we want to use string interpolation, so that they are imported into the nix store and always available as long as the corresponding system configuration is available. (`toString` just converts the path to a corresponding string without importing it into the store.) For stringly typed paths, we can't really do better, but it is a general convention that paths in strings are used for impure paths in nixos configurations.

```suggestion
          if lib.isString value || lib.isPath value then "output ${name} ${value}"
          else if lib.isInt value then "output ${name} ${builtins.toString value}"
```
