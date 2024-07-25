From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 20:14:16 +0000
Message-ID: <234651.rc1692061634@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1692061634
X-GitHub-Login: ShamrockLee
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

> > Currently, the `__functionArgs` of derived build helpers don't include those from their based build helpers due to the nature of `lib.functionArgs`.
>
> Could you elaborate on what nature of `lib.functionArgs` prevents derived build helpers from getting `__functionArgs` of their base build helpers?

By saying "currently," I mean "before the merge of this PR." Current build helpers take plain attribute sets, and the current way of defining new build helpers is to write new attribute-set-taking functions. The build helpers' current `__functionArgs` do not include the ones from their base build helpers.

> I do not follow. Why is attribution removal relevant here?

We could already define new build helpers taking fixed-point arguments by passing all the user-specified arguments down to the base build helper and exploiting the `<pkg>.overrideAttrs` of the resulting package. `extendMkDerivation` is essentially a wrapper around `<pkg>.overrideAttrs`.

This method only works when defining new build helpers rather than when migrating existing ones because the existing ones only pass part of the set of arguments down the base build helpers. It's easy to pass the arguments from plain attribute sets selectively but challenging when taking fixed-point arguments (`(finalAttrs: { })`).

We could solve the issue by refactoring the current build helpers and passing each argument properly, which often implies mass rebuilds and long review time. To speed up the adoption of fixed-point arguments support, this PR introduces another function, `adaptMkDerivation`, as a quick and no-rebuilt workaround for the above issue.

As some of the arguments might be removed before passing to `mkDerivationBase` when using `adaptMkDerivaiton`, inheriting the `__functionArgs` from the `mkDerivationBase` with `adaptMkDerivaiton` would be unsuitable. In the long run, we should encourage the migration from `adaptBuildHelper` to `extendBuildHelper` for non-trivial build helpers to simplify overriding and eliminate the use of custom overriders (e.g., `overridePythonAttrs`).

> > It's possible to add it as a new feature ... Such a feature would also be surprising if the derived build helper doesn't have ellipses as an edge case.
>
> I agree. What about adding a new argument to `lib.extendMkDerivation` and friends to control their behavior? This new argument is an attribute set and currently it has only one attribute: `{ inheritArgsFromBase ? true }`. Note that this attribute set leaves space for future extension.

Taking an additional attribute set to configure the behavior of `extendMkDerivation` is a solution. Still, it seems a bit involved always to add an extra `{ }` to make the `__functionAttrs` prettier.

I'm considering adding the `__functionArgs` inheritance to `extendMkDerivation`. People could still choose `adaptMkDerivation` or the manual `<pkg>.overrideAttrs` should there be any edge case.
