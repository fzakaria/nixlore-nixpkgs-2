From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Sat, 14 Jan 2023 09:12:01 +0000
Message-ID: <209376.rc1070239776@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1065833584@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1065833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1070239776
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,53 @@ rec {
> [...]
>      in recurse [] set;
>  
> +  /* Generate an attribute set by mapping a function over a list of
> +     attribute names.
> +
> +     Example:
> +       mapListToAttrs (name: "x_" + name) [ "foo" "bar" ]
> +       => { bar = "x_bar"; foo = "x_foo"; }

> Okay, so by "strict", you mean in evaluation steps and in what it produces?

Yes, strictness as in evaluation. A result is strict in an in argument when that argument must be evaluated in order produce the result.

-----

> Similarly, I don't see how `listToAttrs ∘ map g` is equivalent to `mapAttrs h ∘ listToAttrs`.

Equivalent in what the design permits to be expressed. The assumption here is that `g` and `h` are equivalent under some conversion, but I figured that was implied. I should've picked `f` and `f'` perhaps.

-----

> It's a tradeoff between simplicity and usability, no?

It's not; see the Fairbairn threshold link. In general, a single function is not easier to use than a composition of functions, unless the composition is non-trivial.

You may have noticed that any grouping of container-related functions can be refactored by abstracting the domain-specific code into parameters and giving the remainder a name. The Fairbairn threshold comes from roughly the observation that we'll eventually have as many instances of this glue code that the best naming scheme is to eventually just name all the functions after their implementations. From those implementations, only the functions with "significant" functionality need to remain and be part of the naming scheme. So instead of the user composing those significant functions, is it simpler or more usable to introduce a naming scheme that just repeats those functions? And that's assuming you get the naming scheme right and that's it's accurate and memorable. Actual code is already accurate and does not need to be memorable.

As I explained, in Nix we have other reasons to add such functions, which are a bit questionable from a usability and simplicity perspective; they're about keystrokes and - even more questionably - performance.

> Isn't it for the developer to not only be able to shorten their code

Indeed it's not. Shortening must not be the goal, but a positive side effect of other choices. Readability _is_ a goal, and shortening may or may not follow from that.

> but to be able to express their intent in different manners and conceptualize their mental models better?

For domain-specific code, yes, but this is not domain-specific code. `mapListToAttrs` conceptually does not abstract anything from "map + `listToAttrs`", except the order of the two, which is an arbitrary decision anyway. It being arbitrary indicates that it is not domain-specific and will lead to surprises because a user may expect the other decision. This is where consistency comes in.

-----

> Consistency in _what_?

Unwritten rules of thumb that explain why certain functions are named the way they are and how their inputs and outputs relate to similarly named functions. I wish I had a better answer, but that's how it is.

> Consistency in the strictness of evaluation?

As lazy as possible. This is only tangentially relevant here.

> Consistency in the applicable data?

If you'd optimize for this, you'd probably divide the library into sublibraries that operate largely on single types, and you'd reduce the functions that operate between the types to a minimum. This implies removing `mapAttrsToList`, but that ship has sailed.

> Consistency in parameter ordering?

Functions called "map" always take a function as their argument. ("first argument" if curried)
