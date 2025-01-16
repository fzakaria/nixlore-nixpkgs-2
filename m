From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 16 Jan 2025 08:19:15 +0000
Message-ID: <234651.rc1917932681@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917932681
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`)
> +
> +    `mkDerivationBase`
> +    : Base build helper, the `mkDerivation`-like build helper to extend
> +
> +    `attrsOverlay`
> +    : An overlay of attribute set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs).
> +    : It is the implementation detail of the result build helper.

@philiptaron I name the overlay `extendArgs`, to emphasize that it's an "extension" (that's how the `lib.fixedPoints` functions called an overlay) to apply to the fixed-point arguments (`finalAttrs: { ... }`), and to distinguish from (the notorious) `lib.extendDerivation`.

By the way, should we rename the `removedArgNames` attribute? I'm out of naming ideas for this one.
