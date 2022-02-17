From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 18:37:48 +0000
Message-ID: <157056.rc809355297@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc809325176@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc809325176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809355297
X-GitHub-Login: roberth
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

I'd prefer not to change this definition, but add a new definition instead. That way usages can switch one by one. It seems likely to break existing code.

Also, a cleaner solution would be to pass the "extend" function to `rattrs` so it can choose where to put it. That way, we don't need an `extenderName` arg, and no dynamic attrset. I think you'll want to use a `let` instead of `fix'`, but that's clearer and faster anyway.

Another point in this space is [lib.encapsulate](https://github.com/NixOS/nixpkgs/pull/158781); also a new function. Although maybe `lib` does not need an internal / `public` distinction. Probably?
