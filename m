From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 27 Jul 2024 04:03:45 +0000
Message-ID: <234651.rc1693766332@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1693766332
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,186 @@ rec {
> [...]
> +        # Inherit the __functionArgs from the base build helper
> +        optionalAttrs inheritFunctionArgs (functionArgs mkDerivationBase)
> +        # Recover the __functionArgs from the derived build helper
> +        // functionArgs (attrsOverlay { })
> +      )
> +    // {
> +      # Passthru attributes attached to the result build helper.
> +      inherit attrsOverlay;

I do not know the motivation and use case of exposing `attrsOverlay`.  Considering composability only, should the exposed overlay take `mkDerivationBase` into consideration?  Something like

```suggestion
      attrsOverlay = lib.composeExtensions mkDerivationBase.attrsOverlay or { } attrsOverlay;
```
