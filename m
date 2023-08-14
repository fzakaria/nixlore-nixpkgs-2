From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation.makeScope: Make `overrideScope` consistent with `makeScopeWithSplicing`
Date: Mon, 14 Aug 2023 03:38:11 +0000
Message-ID: <248988.rc1292940144@nixpkgs.nixlore.dev>
In-Reply-To: <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
References: <248988@nixpkgs.nixlore.dev> <248988.patch.3c1f82f99ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248988#discussion_r1292940144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -269,9 +269,8 @@ rec {
>      let self = f self // {
>            newScope = scope: newScope (self // scope);
>            callPackage = self.newScope {};
> -          overrideScope = g: lib.warn
> -            "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
> -            (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f));
> +          overrideScope = g: makeScope newScope (lib.fixedPoints.extends g f);
> +          # Add a warning after 23.11 and remove after 24.05.

I think the timing should be much more relaxed. Somebody could be using `overrideScope` while still using 23.05 and get the warning that it's deprecated and `overrideScope'` should be used, but then they upgrade to 24.05 on the same day and suddenly `.overrideScope'` is gone, even though they only upgraded by 2 release.
