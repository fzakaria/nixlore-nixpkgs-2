From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 11:34:40 +0000
Message-ID: <122806.rc631746842@nixpkgs.nixlore.dev>
In-Reply-To: <122806.rc631692098@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev> <122806.rc631692098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#discussion_r631746842
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -126,6 +126,10 @@ rec {
>     */
>    dontDistribute = drv: overrideCabal drv (drv: { hydraPlatforms = []; });
>  
> +  /* overridePlatforms changes the supported platforms for a package.
> +   */
> +  overridePlatforms = drv: fn: overrideCabal drv (drv: { platforms = fn pkgs.lib.platforms; });

I don't disagree, and it was definitely for convenience only. My original plan was to see if I could accomplish this with even less boilerplate, as maybe `platformOverrides = { honk = platforms.linux; ... }`, but I went for something like this to keep the diff small this close to release.

So, we can of course inline it all:

```nix
{
  honk = overridePlatforms super.honk pkgs.lib.platforms.linux;
}
```

Or maybe introduce a variable?

```nix
let
  inherit (pkgs.lib) platforms;
in {
  honk = overridePlatforms super.honk platforms.linux;
}
```

Though this file does not contain any yet, and I'm not sure if it's desirable.
