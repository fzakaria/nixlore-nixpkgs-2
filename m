From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 20:17:06 +0000
Message-ID: <234651.rc1692064295@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1692064295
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

I added the `__functionArgs` inheritance to `extendMkDerivation`. Please take a look.
