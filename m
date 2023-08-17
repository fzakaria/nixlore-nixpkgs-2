From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Thu, 17 Aug 2023 12:21:29 +0000
Message-ID: <248220.rc1297140930@nixpkgs.nixlore.dev>
In-Reply-To: <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.patch.13c278cb1cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1297140930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -53,42 +53,96 @@ rec {
>        else converge f x';
>  
>    /*
> -    Modify the contents of an explicitly recursive attribute set in a way that
> -    honors `self`-references. This is accomplished with a function
> +    `extends overlay f` applies the overlay `overlay` to the fixed-point function `f` to get a new fixed-point function.

"Fixed point function" is hard to define and would be a confusing term. I think we can avoid introducing this term.

```suggestion
    Apply an overlay.
    
    Consider `extends overlay f`, where `f` is a function that's suitable for passing to `fix`.
    Instead of tying the fixed-point, `extends` returns a modification of `f` with the `overlay` applied.
    This means that the "self" parameter of `f` will not refer to `f`'s return value, but rather to the value after applying the overlay.
```
