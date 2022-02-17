From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake/nixosSystem: pass the final lib to eval-config.nix
Date: Thu, 17 Feb 2022 18:15:31 +0000
Message-ID: <160459.rc809337467@nixpkgs.nixlore.dev>
In-Reply-To: <160459.patch.73031b61b977@nixpkgs.nixlore.dev>
References: <160459@nixpkgs.nixlore.dev> <160459.patch.73031b61b977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160459#discussion_r809337467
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

(see also https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809325176 for why this is necessary)
