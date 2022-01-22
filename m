From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Sat, 22 Jan 2022 19:52:37 +0000
Message-ID: <155669.rc790178934@nixpkgs.nixlore.dev>
In-Reply-To: <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r790178934
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -99,6 +100,49 @@ rec {
> [...]
> +       => { _type = "option"; default = «derivation /nix/store/jxx55cxsjrf8kyh3fp2ya17q99w7541r-ghc-8.10.7.drv»; defaultText = { ... }; description = "The GHC package to use."; example = { ... }; type = { ... }; }
> +  */
> +  mkPackageOption =
> +    # Package set (a specific version of nixpkgs)
> +    pkgs:
> +      # Name for the package, shown in option description
> +      name:
> +      { default ? [ name ], example ? null }:

just a tiny stilistic nit if your going to go over it anyway:
```suggestion
    pkgs: # Package set (a specific version of nixpkgs)
    name: # Name for the package, shown in option description
    { default ? [ name ], example ? null }:
```
