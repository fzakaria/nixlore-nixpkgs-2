From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 27 Jul 2024 11:21:34 +0000
Message-ID: <234651.rc1693942472@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1693925073@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1693925073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1693942472
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,186 @@ rec {
> [...]
> +      (fpargs: modify ((mkDerivationBase fpargs).overrideAttrs attrsOverlay))
> +      # Add __functionArgs
> +      (
> +        # Inherit the __functionArgs from the base build helper
> +        optionalAttrs inheritFunctionArgs (functionArgs mkDerivationBase)
> +        # Recover the __functionArgs from the derived build helper
> +        // functionArgs (attrsOverlay { })
> +      )

> should that argument foo be removed from the result __functionArgs?

Ideally, yes. However, there's no programmatic way to achieve such removal.
