From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 12:51:48 +0000
Message-ID: <234651.rc1209288102@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1209288102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -312,4 +319,68 @@ rec {
>        };
>      in self;
>  
> +  /* Define a new builder supporting recursive attributes (fixed-point style input)
> +     from an existing one with such support.

I think "supporting recursive attributes" is a red herring. It sounds like `rec { }` needs special support in functions that take such arguments, whereas they don't. It's just that `rec { }` made redundant because it doesn't interact with first-class fixpoints.
By avoiding somewhat unnecessary terms like fixpoint, at least in the introduction, we can make the documentation more accessible.
Perhaps something like this?

```suggestion
  /* Define a `mkDerivation`-like function based on another `mkDerivation`-like function.
     
     `mkDerivation` gives access to its final set of derivation attributes when it is passed a function, or when it is passed an overlay-style function in `overrideAttrs`. Instead of composing new `mkDerivation`-like builders using normal function composition, `extendRecursiveBuilder` makes sure that the returned builder supports such first class recursion like `mkDerivation` does.
```
