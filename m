From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Fri, 18 Jul 2025 14:50:49 +0000
Message-ID: <254790.rc2216258771@nixpkgs.nixlore.dev>
In-Reply-To: <254790.rc1323465281@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.rc1323465281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r2216258771
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -710,6 +710,23 @@ rec {
> [...]
> +    # submodules need an option with a type str which is used to find the corresponding type
> +    taggedSubmodules =
> +      { types
> +      , specialArgs ? {}
> +      }: mkOptionType rec {
> +      name = "taggedSubmodules";
> +      description = "one of ${concatStringsSep "," (attrNames types)}";
> +      check = x: if x ? type then types.${x.type}.check x else throw "No type option set in:\n${lib.generators.toPretty {} x}";

Normally you'd only call `evalModules` in one place to form the entrypoint of your configuration system. For example, in NixOS this would be `nixosSystem` (or a function that it calls), but often you'll be integrating your code into an existing configuration system like NixOS, nix-darwin, home-manager etc, which takes care of this for you. If that is the case, you may not even need `evalModules` functionality, or you would use `types.submodule` to do it for you and attach it to a new option in the existing configuration system. It is rare to have to deal with `evalModules`, and, I'd say, at least as rare to have to deal with `merge` and `check` directly, whose contracts follow specific rules that you may not expect, such as not checking the whole value, and doing more of the checking in the result of `merge`. (We should document them after our planned changes in https://github.com/NixOS/nixpkgs/pull/391544)
So do you really need to call these directly, or what is your use case?
