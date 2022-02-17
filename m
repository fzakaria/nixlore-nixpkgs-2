From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 18:19:11 +0000
Message-ID: <157056.rc809340570@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc809325176@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc809325176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809340570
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

Though actually if the flake used `lib = self.outputs.lib` instead of `lib = final`, then it should also work.

I am just a tiny bit worried regarding this change that it might cause infinite recursions for certain scenarios when it didn't before, because the `.extend` now goes through the fixed-point, meaning that `rattrs` needs to be evaluated before `.extend` can be accessed
