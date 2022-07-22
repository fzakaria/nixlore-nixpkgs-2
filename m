From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.aeson-typescript: fix the testsuite and unbreak
Date: Fri, 22 Jul 2022 03:08:47 +0000
Message-ID: <182389.rc927251515@nixpkgs.nixlore.dev>
In-Reply-To: <182389.patch.aa41b54e51af@nixpkgs.nixlore.dev>
References: <182389@nixpkgs.nixlore.dev> <182389.patch.aa41b54e51af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182389#discussion_r927251515
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -858,6 +858,16 @@ self: super: builtins.intersectAttrs super {
>      );
>    hercules-ci-cnix-store = super.hercules-ci-cnix-store.override { nix = pkgs.nixVersions.nix_2_9; };
>  
> +  # the testsuite fails because of not finding tsc without some help
> +  aeson-typescript = overrideCabal (drv: {
> +    buildTools = drv.buildTools or [] ++ [ pkgs.nodePackages.typescript ];

One nitpick: I think this should be `testToolDepends` instead of `buildTools`.

If you look through `pkgs/development/haskell-modules/generic-builder.nix` you can see that `testToolDepends` is used almost the same as `buildTools`, except that it gets ignored if you set `dontCheck` (which I believe is what we want in this case).

Other than that, this LGTM, thanks!
