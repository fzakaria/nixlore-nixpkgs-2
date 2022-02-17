From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 18:13:00 +0000
Message-ID: <157056.rc809335011@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc809325176@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc809325176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809335011
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -107,7 +107,7 @@ rec {
>    # Same as `makeExtensible` but the name of the extending attribute is
>    # customized.
>    makeExtensibleWithCustomName = extenderName: rattrs:
> -    fix' rattrs // {
> +    fix' (self: rattrs self // {
>        ${extenderName} = f: makeExtensibleWithCustomName extenderName (extends f rattrs);
> -   };
> +    });

Oh I think I get it. Here's an example that illustrates this: Previously if one wanted to `.extend` `lib` within an `.extend` of a `lib` itself, you'd have to manually do a fixed-point in order to have access to the `.extend`:

```nix
let
  result = lib.extend (final: prev: {
    x = 10;

    nested = result.extend (final: prev: {
      y = 10;
    });
  });
in result
```

Because if you just tried to `final.extends`, that doesn't work:

```nix
lib.extend (final: prev: {
  x = 10;

  nested = final.extend (final: prev: {
    y = 10;
  });
})
```

```
error: attribute 'extend' missing

       at /home/infinisil/src/nixpkgs/test.nix:6:12:

            5|
            6|   nested = final.extend (final: prev: {
             |            ^
            7|     y = 10;
```

This change makes that work however.
