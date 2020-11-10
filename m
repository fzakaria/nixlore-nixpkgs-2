From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Tue, 10 Nov 2020 14:44:41 +0000
Message-ID: <103061.rc520616425@nixpkgs.nixlore.dev>
In-Reply-To: <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.patch.29dc1276c9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r520616425
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -77,6 +77,12 @@ rec {
> [...]
>        in fApplied // g self super';
>  
> +  # Compose several extending functions of the type expected by 'extends' into
> +  # one where changes made in preceding functions are made available to
> +  # subsequent ones.
> +  composeExtensionss =
> +    lib.foldr (x: y: composeExtensions x y) (self: super: {});
> +

A few things:

1. I'm not a huge fan of this naming.  It almost looks like a spell miss.  However, I don't really have a suggestion for a better name. (_edit_: I thought of a couple suggestions: `foldExtensions`, `composeManyExtensions`, `composeExtensionsMany`)
2. Could you add either some sort of example to the docs, or maybe a type signature?  It is hard to tell how it should be used just from the comment on the function.
3. I'd suggestion pulling this out into a separate commit, since you wouldn't want it to get removed if the hoogle thing was reverted for whatever reason.
