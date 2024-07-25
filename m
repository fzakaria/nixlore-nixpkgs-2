From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 17:34:07 +0000
Message-ID: <234651.rc1691873399@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691873399
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,171 @@ rec {
> [...]
> +    # Argument set adapter, a function in the form `finalAttrs: args: { ... }`
> +    # which turns the argument set of the result build helper into that for the
> +    # base build helper.
> +    # This acts as the implementation detail of the result build helper.
> +    adaptArgs:
> +    mirrorFunctionArgs
> +      # Make the __functionArgs looks like one from a build helper accepting plain attribute set.
> +      (adaptArgs { })

> Currently, the `__functionArgs` of derived build helpers don't include those from their based build helpers due to the nature of `lib.functionArgs`.

Could you elaborate on what nature of `lib.functionArgs` prevents derived build helpers from getting `__functionArgs` of their base build helpers?  I think it is doable if `(adaptArgs { })` is changed to something like this:

```nix
(lib.setFunctionArgs
  (_: _)
  (lib.functionArgs mkDerivationBase // lib.functionArgs (adaptArgs { })))
```

> It's possible to add it as a new feature ... Such a feature would also be surprising if the derived build helper doesn't have ellipses as an edge case.

I agree.  What about adding a new argument to `lib.extendMkDerivation` and friends to control their behavior?  This new argument is an attribute set and currently it has only one attribute: `{ inheritArgsFromBase ? true }`.  Note that this attribute set leaves space for future extension.

> it might not be a good idea for `adaptMkDerivation`- derived build helpers to inherit `__functionArgs` from the base build helper, as the primary goal of `adaptMkDerivation` is to allow attribution removal before passing to the base build helper.

I do not follow.  Why is attribution removal relevant here?
