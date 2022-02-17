From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 20:38:51 +0000
Message-ID: <157056.rc809448594@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc809325176@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc809325176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809448594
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

> To use `.extend` you need `rattrs self` to be evaluated up to its keys

Oh that's a good point, my increased strictness argument doesn't work because it was just as strict before.

With that not being a thing, I don't think there's anything to worry anymore with this change.
