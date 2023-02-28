From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 28 Feb 2023 14:11:35 +0000
Message-ID: <217243.rc1120121811@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.56a414180fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1120121811
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -577,14 +586,34 @@ lib.extendDerivation
> [...]
> +          value = strict.${outputName};
> +        }) outputs)
> +      // {
> +        type = "derivation";
> +        inherit outputName outputs;
> +        inherit (strict) drvPath;
> +        inherit (drvAttrs) name;
> +        ${if attrs.__cleanAttrs or false then null else "drvAttrs"} = drvAttrs;

```suggestion
        ${if attrs.__cleanAttrs or false then "internals" else "drvAttrs"} = drvAttrs;
```

Realistically, I think we'll want easier access than having to call a function to extract these bits. Having to go through a function means that the CLI becomes kind of useless, and same for tab completion in the repl.
"`internals`" does capture the intent of the attribute better: if you're going to use them, you're going to be affected by changes to internals, which are more likely than changes to the other attributes, which are implied to be a fairly stable interface. The name also opens up the possibility of exposing internals that aren't necessarily derivation arguments, but things that are currently in inaccessible `let` bindings.
