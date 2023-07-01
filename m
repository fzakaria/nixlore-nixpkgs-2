From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Sat, 01 Jul 2023 09:32:07 +0000
Message-ID: <238739.rc1248731685@nixpkgs.nixlore.dev>
In-Reply-To: <238739.patch.416b3704df9f@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev> <238739.patch.416b3704df9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#discussion_r1248731685
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -264,13 +265,38 @@ in
>  
>      # Pre-defined combined packages for TeX Live schemes,
>      # to make nix-env usage more comfortable and build selected on Hydra.
> -    combined = with lib; recurseIntoAttrs (
> +    combined = with lib;
> +      let
> +        # these license lists should be the union of the licenses of the packages the schemes contain.

```suggestion
        # these license lists should be the sorted union of the licenses of the packages the schemes contain.
```
