From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 27 Jul 2024 04:51:20 +0000
Message-ID: <234651.rc1693814595@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1693766332@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1693766332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1693814595
X-GitHub-Login: ShamrockLee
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

I exposed `attrsOverlay` so that people could experiment with the idea of applying attribute overlays to `overrideAttrs` proposed by Robert in the review comment:

https://github.com/NixOS/nixpkgs/pull/234651#pullrequestreview-1449421826

Considering composability, maybe we could change it to `attrsOverlays`?
```nix
{
  attrsOverlays = mkDerivationBase.attrsOverlays or [ ] ++ [ attrsOverlay ];
}
```
