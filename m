From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Thu, 28 Sep 2023 14:35:17 +0000
Message-ID: <248220.rc1340254150@nixpkgs.nixlore.dev>
In-Reply-To: <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1340254150
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -53,42 +53,96 @@ rec {
> [...]
> -    Modify the contents of an explicitly recursive attribute set in a way that
> -    honors `self`-references. This is accomplished with a function
> +    `extends overlay f` applies the overlay `overlay` to the fixed-point function `f` to get a new fixed-point function.
> +    Overlays allow modifying and extending fixed-point functions, specifically ones returning attribute sets.
>  
> -    ```nix
> -    g = self: super: { foo = super.foo + " + "; }
> +    A fixed-point function is a function which is intended to be evaluated by passing the result of itself as the argument, only possible due to Nix's lazy evaluation.

```suggestion
    A fixed-point function is a function which is intended to be evaluated by passing the result of itself as the argument.
    This is possible due to Nix's lazy evaluation.
```
