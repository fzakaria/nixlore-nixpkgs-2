From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.diagrams-{pandoc,builder,gtk,cairo}: Fix some packages in the diagrams family
Date: Sun, 09 Jul 2023 10:53:52 +0000
Message-ID: <240399.rc1257459364@nixpkgs.nixlore.dev>
In-Reply-To: <240399.rc1257386618@nixpkgs.nixlore.dev>
References: <240399@nixpkgs.nixlore.dev> <240399.rc1257386618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240399#discussion_r1257459364
X-GitHub-Login: sternenseemann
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

I generally dislike carrying patches for bug fixes (beyond more or less trivial compilation failures) that don't affect nixpkgs itself. Can we just disable the `ps` flag instead?
