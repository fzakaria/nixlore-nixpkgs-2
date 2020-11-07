From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add documentationTarball to lib
Date: Sat, 07 Nov 2020 11:27:54 +0000
Message-ID: <103066.rc519167564@nixpkgs.nixlore.dev>
In-Reply-To: <103066.patch.02a5994bc4ad@nixpkgs.nixlore.dev>
References: <103066@nixpkgs.nixlore.dev> <103066.patch.02a5994bc4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103066#discussion_r519167564
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -232,6 +232,31 @@ rec {
> [...]
>    });
>  
> +  /* Create a documentation tarball suitable for uploading to Hackage instead
> +     of building the package.
> +   */
> +  documentationTarball = pkg:
> +    pkgs.lib.overrideDerivation pkg (drv: {
> +      name = "${drv.pname}-${drv.version}-docs";

This is a pretty small nitpick, but couldn't this be

```suggestion
      name = "${drv.name}-docs";
```

And below as well.
