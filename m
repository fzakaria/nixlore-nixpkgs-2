From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.diagrams-{pandoc,builder,gtk,cairo}: Fix some packages in the diagrams family
Date: Sun, 09 Jul 2023 09:18:56 +0000
Message-ID: <240399.rc1257445977@nixpkgs.nixlore.dev>
In-Reply-To: <240399.rc1257386618@nixpkgs.nixlore.dev>
References: <240399@nixpkgs.nixlore.dev> <240399.rc1257386618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240399#discussion_r1257445977
X-GitHub-Login: ozkutuk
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

Sadly, I don't think so. The upstream PR is created against the master branch, but the Hackage revision is not on master yet. Moreover, the [hackage revision](https://hackage.haskell.org/package/diagrams-builder-0.8.0.5/revision/5.cabal) contains some changes from the [latest commit](https://github.com/diagrams/diagrams-builder/commit/9ebe6a678b37df5929efc2dca49cda73512b2ccd) (`lens == 5.2`), but not others (`base == 4.17`). Therefore I had to pull the patch from the PR and edit it to account for this partiality myself, otherwise the patch wouldn't apply cleanly. If there is any other way to do this cleaner, I would like to hear for sure!
