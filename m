From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.update-nix-fetchgit fixes
Date: Sat, 07 Nov 2020 04:22:30 +0000
Message-ID: <102997.rc519097591@nixpkgs.nixlore.dev>
In-Reply-To: <102997.rc519084582@nixpkgs.nixlore.dev>
References: <102997@nixpkgs.nixlore.dev> <102997.rc519084582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102997#discussion_r519097591
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1445,6 +1450,37 @@ self: super: {
> [...]
> +      hnix = self.hnix.override { inherit optparse-applicative; };
> +      tasty = self.tasty.override { inherit optparse-applicative; };
> +      tasty-golden = self.tasty-golden.override {
> +        inherit tasty optparse-applicative;
> +        tasty-hunit = self.tasty-hunit.override { inherit tasty; };
> +      };
> +    }) (drv: {
> +      buildTools = drv.buildTools or [ ] ++ deps ++ [ pkgs.makeWrapper ];

> They're used for the tests.

In that case, I imagine they should probably go in `testToolDepends`?
