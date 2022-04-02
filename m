From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/make-derivation: check that all inputs are of an appropriate type
Date: Sat, 02 Apr 2022 16:41:20 +0000
Message-ID: <157106.rc841095528@nixpkgs.nixlore.dev>
In-Reply-To: <157106.patch.b3e88559999d@nixpkgs.nixlore.dev>
References: <157106@nixpkgs.nixlore.dev> <157106.patch.b3e88559999d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157106#discussion_r841095528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -128,6 +128,10 @@ let
>      else lib.subtractLists hardeningDisable (defaultHardeningFlags ++ hardeningEnable);
>    # hardeningDisable additionally supports "all".
>    erroneousHardeningFlags = lib.subtractLists supportedHardeningFlags (hardeningEnable ++ lib.remove "all" hardeningDisable);
> +
> +  checkDependencyList = name: deps: lib.flip lib.imap1 deps (index: dep:
> +    if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "path" then dep
> +    else throw "Dependency is not a derivation: element ${toString index} of ${name} for ${attrs.name or attrs.pname}");

```suggestion
    else throw "Dependency is not a valid type: element ${toString index} of ${name} for ${attrs.name or attrs.pname}");
```
maybe, since null and paths are in fact supported?
