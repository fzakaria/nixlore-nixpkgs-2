From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Wed, 07 Dec 2022 18:51:15 +0000
Message-ID: <204840.rc1042566993@nixpkgs.nixlore.dev>
In-Reply-To: <204840.rc1042553204@nixpkgs.nixlore.dev>
References: <204840@nixpkgs.nixlore.dev> <204840.rc1042553204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840#discussion_r1042566993
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -247,16 +247,7 @@ let
> [...]
> -  # of not providing full type checking (part of the type check is
> -  # done by the module evaluation itself). Therefore, the checks
> -  # will not recurse into attributes.
> -  # We still provide the full type for documentation
> -  # purposes and in the hope that they will be used eventually.
> -  # See https://github.com/NixOS/nixpkgs/pull/191171 for an attempt
> -  # to fix this, or mkOptionType in lib/types.nix for more information.
> +  # TODO make this into a proper module and use the generic option documentation generation?

Wouldn't disallowing raw module syntax be as easy as `{ ... }: { config = meta; }` ?

Somewhat tangentially, the module system is already leaking in an undesirable way:

```
nix-repl> lib.typeCheck lib.types.str (lib.mkIf true "a")
true
```

This is hard to fix because `type.check` and `mergeDefinitions` are so tightly coupled.
