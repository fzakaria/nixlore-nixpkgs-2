From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 26 Jul 2024 00:00:35 +0000
Message-ID: <234651.rc1692297995@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1692297995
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

Thanks for the detailed explanation!

I should have been more clear about what I do not follow.  I understand the motivation for `lib.adaptMkDerivaiton` well.

> As some of the arguments might be removed before passing to `mkDerivationBase` when using `adaptMkDerivaiton`, inheriting the `__functionArgs` from the `mkDerivationBase` with `adaptMkDerivaiton` would be unsuitable.

What I do not quite get is the logic behind this statement.  Now after thinking about it for a while, I figure it out.  If the base build helper has an argument with the same name as the argument of the derived build helper you want to remove, then not inheriting arguments may be better.  However, in other cases, I think it is better to do the inheritance.
