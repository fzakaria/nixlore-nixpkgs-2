From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Sat, 17 Oct 2020 16:12:10 +0000
Message-ID: <99132.rc506958092@nixpkgs.nixlore.dev>
In-Reply-To: <99132.patch.68955fe61268@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev> <99132.patch.68955fe61268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#discussion_r506958092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -94,9 +94,12 @@ rec {
>      , # The deprecation message to display when this type is used by an option
>        # If null, the type isn't deprecated
>        deprecationMessage ? null
> +    , # The subtypes of this type. This is currently only used for being able to
> +      # issue deprecation warnings recursively
> +      subtypes ? {}

A subtype relation is typically defined by the property that all inhabitants of one type are inhabitants of some other type. Object-oriented programmers may think of the Liskov principle. In Haskell you have `a -> a` as a subtype of `Int -> Int`, etc.

I propose `occurringTypes`. `member`, `element` etc seems to be too specific. 'Occurrence' is used in the literature. 'Occurs check' comes to mind.
