From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Wed, 01 Mar 2023 05:23:28 +0000
Message-ID: <217243.rc1121164081@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.c24b772883a6@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.c24b772883a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1121164081
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +98,7 @@ in
>        # `lazyDerivation` caller knew a shortcut, be taken from there.
>        meta = args.meta or checked.meta;
>      } // passthru;
> +
> +  inspectMkDerivationArgs = drv:
> +    (drv.overrideAttrs (o: { passthru.__inspectArgs = o; })).__inspectArgs;

Not sure if relevant for this PR, but  sometimes it is useful to extract arguments of other layers of package functions. Therefore a more generic implementation could be useful here:
```nix
inspectDerivationArgsVia = funcName: drv:
    (drv.${funcName} (o: { passthru.__inspectArgs = o; })).__inspectArgs;
    
inspectMkDerivationArgs = inspectDerivationArgsVia "overrideAttrs";
```
