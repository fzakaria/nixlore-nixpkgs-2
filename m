From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 09:26:41 +0000
Message-ID: <234651.rc1691135298@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691135298
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,171 @@ rec {
> [...]
> +    # This acts as the implementation detail of the result build helper.
> +    adaptArgs:
> +    mirrorFunctionArgs
> +      # Make the __functionArgs looks like one from a build helper accepting plain attribute set.
> +      (adaptArgs { })
> +      # Adds the fixed-point style support
> +      (fpargs: mkDerivationBase (finalAttrs:
> +        adaptArgs finalAttrs (lib.toFunction fpargs finalAttrs)

nit: `toFunction`  [is][1] in scope
```suggestion
        adaptArgs finalAttrs (toFunction fpargs finalAttrs)
```

[1]: https://github.com/NixOS/nixpkgs/pull/234651/files#diff-bfe3742899d9abd995e3b03ca21225dfc95b9d94d49898c45f2dfc435428c140R11
