From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 19:17:23 +0000
Message-ID: <254790.rc1323458301@nixpkgs.nixlore.dev>
In-Reply-To: <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r1323458301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -710,6 +710,23 @@ rec {
> [...]
> +    # A type that is one of several submodules, similiar to types.oneOf but is usable inside attrsOf or listOf
> +    # submodules need an option with a type str which is used to find the corresponding type
> +    taggedSubmodules =
> +      { types
> +      , specialArgs ? {}
> +      }: mkOptionType rec {
> +      name = "taggedSubmodules";
> +      description = "one of ${concatStringsSep "," (attrNames types)}";

```suggestion
      description = "submodule with type tag";
      descriptionClass = "composite";
```

The valid type values can be documented in a generated `type` option.
