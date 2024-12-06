From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 06 Dec 2024 17:17:31 +0000
Message-ID: <234651.rc1873729218@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1693925073@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1693925073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1873729218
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

> > should that argument foo be removed from the result __functionArgs?
> 
> Ideally, yes. However, there's no programmatic way to achieve such removal.

Update: it would be possible if we make `adaptMkDerivaiton` take an argument `removedAttrs` and then takes a function that returns the attributes to update. The usage of such interface would be

```nix
{
  mkLocalDerivation = adaptMkDerivation
    {
      removedAttrs = [ "specialArgs" ];
    }
    stdenv.mkDerivation
    (
      finalAttrs:
      {
        preferLocalBuild ? true,
        allowSubstitutes ? false,
        specialArg ? (_: false),
        ...
      }@args:
      {
        inherit preferLocalBuild allowSubstitutes;
        passthru = { inherit specialArgs; } // args.passthru or { };
      }
    );
}
```

Such interface is similar to `extendMkDerivation`:


```nix
{
  mkLocalDerivation = extendMkDerivation
    { }
    stdenv.mkDerivation
    (
      finalAttrs:
      {
        preferLocalBuild ? true,
        allowSubstitutes ? false,
        ...
      }@args:
      {
        inherit preferLocalBuild allowSubstitutes;
      }
    );
}
```
