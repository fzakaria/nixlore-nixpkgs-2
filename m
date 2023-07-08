From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.diagrams-{pandoc,builder,gtk,cairo}: Fix some packages in the diagrams family
Date: Sat, 08 Jul 2023 23:38:41 +0000
Message-ID: <240399.rc1257386618@nixpkgs.nixlore.dev>
In-Reply-To: <240399.patch.7343166eed2e@nixpkgs.nixlore.dev>
References: <240399@nixpkgs.nixlore.dev> <240399.patch.7343166eed2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240399#discussion_r1257386618
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2697,8 +2697,27 @@ self: super: {
> [...]
>    sfnt2woff = doJailbreak super.sfnt2woff;
>  
> -  # 2023-03-05: restrictive bounds on base https://github.com/diagrams/diagrams-gtk/issues/11
> -  diagrams-gtk = doJailbreak super.diagrams-gtk;
> +  # 2023-06-28: https://github.com/diagrams/diagrams-builder/pull/36
> +  diagrams-builder =
> +    overrideCabal (drv: assert drv.version == "0.8.0.5" && drv.revision == "5"; {
> +      patches = [ ./patches/diagrams-builder-fix-ps.patch ];

We generally try not to carry around patches in Nixpkgs.  Is there some way you can pull this from an upstream PR or commit?
