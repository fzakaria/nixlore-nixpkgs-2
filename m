From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve the documentation of `lib.extends` and how it relates to overlays
Date: Wed, 30 Aug 2023 10:19:55 +0000
Message-ID: <248220.rc1310042823@nixpkgs.nixlore.dev>
In-Reply-To: <248220.rc1297140930@nixpkgs.nixlore.dev>
References: <248220@nixpkgs.nixlore.dev> <248220.rc1297140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248220#discussion_r1310042823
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

> Apply an overlay to a fixed-point function.

This is too much and too vague for no reason.
There's really only one way we can "apply" an overlay, and we have to explain what kind of function that is anyway.
"Fixed-point function" sounds nice, and we might have some intuition about what that might be, but this is completely idiosyncratic to Nixers, which makes it bad for an introduction.
In fact it could be defined in either of two ways
- Just `fix`
- A function that has a fixed-point, which would be wrong here! The fixed point of `f` is completely irrelevant, **if it even exists**, because we won't be taking it. Instead we may take the fixed-point of the _composition of `f` with an overlay_, but `extends` isn't even doing that.

Now this does remind me that "apply" may be the wrong term for this composition. The "application" of a fixed point happens in `fix`, or "by" `fix` if that's acceptable language.
I don't think "compose" is appropriate either, because composition generally refers to objects of some kind of same-ish type, such as two or more _functions_, two or more _modules_, etc. Not operands that need distinct terms for a description.

An accurate introductory description would be "Extend a function by means of an overlay". This is close to @infinisil's original introduction, but without the code. "Use an overlay to extend a function" if we care about argument order in the intro.

I also think it's good to address that `f` might be thought of as possibly having a fixed point, but that it won't be used that way.

````suggestion
    Extend a function using an overlay.

    Consider the context of an `extend` invocation to be:

    ```nix
    let f = self: ...;
    in extends overlay f
    ```

    Instead of tying the fixed-point of `f`, `extends` returns a composition of `f` with the `overlay` applied.
    This means that the `self` parameter of `f` will not refer to `f`'s return value, but rather to the value after applying the overlay.
````

Maybe we could cut down a bit on the meta language

````suggestion
    Extend a function using an overlay.

    Consider

    ```nix
    let f = self: ...;
    in extends overlay f
    ```

    Instead of tying the fixed-point of `f`, `extends` returns a composition of `f` with the `overlay` applied.
    This means that the `self` parameter of `f` will not refer to `f`'s return value, but rather to the value after applying the overlay.
````

("with the `overlay` applied", "applying the overlay" are valid here because it refers to the overlay as a (curried) _function_. It would not be valid as a description of the `extends` interface. Overexplaining for the purpose of our discussion only)
