From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Thu, 12 Jan 2023 18:38:23 +0000
Message-ID: <209376.rc1068486436@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1065833584@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1065833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1068486436
X-GitHub-Login: cyntheticfox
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

> The apostrophe generally refers to the function being either new, or more strict. Both apply in this case. mapAttrs can return the attribute set spine (attrNames + thunks) without evaluating any of the attrValues, whereas mapAttrs' is generally more strict, having to evaluate the function for each of the attributes. It does depend on the strictness of the passed function.

Okay, so by "strict", you mean in evaluation steps and in what it produces? I suppose that yes, it is more "general" in the sense that _all_ functions compliant with its type will work with attribute sets, though when I think "generality", I'm thinking of the data on which I'm operating, and what I can do with it, which I suppose would be "flexibility" instead, which mapAttrs' does have.

---

Similarly, I don't see how `listToAttrs ∘ map g` is equivalent to `mapAttrs h ∘ listToAttrs`. `listToAttrs` is predicated on the applied data set being pairs of name-value form, with `concatMapAttrs` operating on one existing attrset. I continually came across the issue of wanting to transform both name and value for lists, and kept running into not having an easy way of expressing it available.

I originally thought to take two separate functions and have it be of type `(A -> String) -> (A -> Any) -> [A] -> AttrSet`, but was pointed out it could be reduced, though IMO at the cost of immediate observable usability.

---

> For context, consistency in a library like this is very important...

Therein is my point. Consistency in _what_? Consistency in the strictness of evaluation? Consistency in the applicable data? Consistency in parameter ordering?

It's a tradeoff between simplicity and usability, no? You can have a library designed for the purpose of a strict language for package writing or testing, but that doesn't explain why the library functions available go beyond such. Isn't it for the developer to not only be able to shorten their code, but to be able to express their intent in different manners and conceptualize their mental models better?
