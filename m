From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.update-nix-fetchgit fixes
Date: Sat, 07 Nov 2020 02:34:34 +0000
Message-ID: <102997.rc519084426@nixpkgs.nixlore.dev>
In-Reply-To: <102997.patch.4df9d2cb40d4@nixpkgs.nixlore.dev>
References: <102997@nixpkgs.nixlore.dev> <102997.patch.4df9d2cb40d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102997#discussion_r519084426
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1445,6 +1450,37 @@ self: super: {
> [...]
> +      optparse-applicative = self.optparse-applicative_0_16_0_0;
> +      hnix = self.hnix.override { inherit optparse-applicative; };
> +      tasty = self.tasty.override { inherit optparse-applicative; };
> +      tasty-golden = self.tasty-golden.override {
> +        inherit tasty optparse-applicative;
> +        tasty-hunit = self.tasty-hunit.override { inherit tasty; };
> +      };
> +    }) (drv: {

I imagine you can probabbly use `overrideScope` instead of `override` to simplify this section of code a little.  It basically allows you to override things recursively.

There should be some examples of doing this in this file.
