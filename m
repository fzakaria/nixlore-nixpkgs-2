From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Mon, 21 Aug 2023 00:20:15 +0000
Message-ID: <250416.rc1299461925@nixpkgs.nixlore.dev>
In-Reply-To: <250416.rc1299430625@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.rc1299430625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1299461925
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -478,12 +478,14 @@ let
>      texliveBinaries = bin;
>    };
>  
> -  tl = lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
> +  texlivePackages = lib.makeScope newScope (self: lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:

> "broken" callPackage and newScope attributes.

My problem is probably that I don't quite understand what `newScope` is supposed to do. Is it to make it so the new `callPackage` knows all the attributes from the previous scope?

> Edit: there also is `lib.makeExtensibleWithCustomName`.

Excellent. We want camel case attributes whenever possible to avoid a repeat of the `combine` clash, and `makeScope` injects `packages`, low risk name for sure, but still a risk. If we don't have a use for `newScope` and `callPackage`, it seems like an obvious choice.
