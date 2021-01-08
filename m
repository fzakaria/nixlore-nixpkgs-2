From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 13:10:11 +0000
Message-ID: <108765.rc553934239@nixpkgs.nixlore.dev>
In-Reply-To: <108765.patch.5ab7854fbdfc@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev> <108765.patch.5ab7854fbdfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#discussion_r553934239
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -937,7 +937,20 @@ self: super: {
> [...]
> +        tasty = pkgs.haskellPackages.tasty_1_4_0_2;
> +      };
> +
> +      dhallJsonWithOverrides = super.dhall-json.override {
> +        tasty-hunit = tastyHunitWithOverrides;
> +        tasty-silver = self.tasty-silver.override {
> +          tasty-hunit = tastyHunitWithOverrides;
> +        };

@cideM I'm not really sure what to do here.

Maybe you could move this `tasty-silver` override to the top-level in this file?  I don't think it makes sense to have `tasty-silver` _only_ working for `dhall-json`.

Alternatively, you could use `overrideScope` on `dhall-json` so all you have to do is override the `tasty` version, and that gets automatically propogated to `tasty-silver` and `tasty-hunit`. (grep through this file for other examples of `overrideScope`)
