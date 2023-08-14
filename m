From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation.makeScope: Make `overrideScope` consistent with `makeScopeWithSplicing`
Date: Mon, 14 Aug 2023 15:24:28 +0000
Message-ID: <248988.rc1293626276@nixpkgs.nixlore.dev>
In-Reply-To: <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
References: <248988@nixpkgs.nixlore.dev> <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248988#discussion_r1293626276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -269,10 +269,11 @@ rec {
> [...]
>            newScope = scope: newScope (self // scope);
>            callPackage = self.newScope {};
> -          overrideScope = g: lib.warn
> -            "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
> -            (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f));
> -          overrideScope' = g: makeScope newScope (lib.fixedPoints.extends g f);
> +          overrideScope = g: makeScope newScope (lib.fixedPoints.extends g f);
> +          # Remove after 24.05 is released.

```suggestion
```

Removal should definitely take a bunch longer! Otherwise somebody who's still used to using `.overrideScope'` updating from 23.11 to 24.11 would suddenly get an error!

Like yeah it can be removed at some point, but many people don't update to every NixOS release, and it doesn't cost us anything to leave the attribute in for some time.
