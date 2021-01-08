From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 13:14:44 +0000
Message-ID: <108765.rc553936411@nixpkgs.nixlore.dev>
In-Reply-To: <108765.rc553934239@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev> <108765.rc553934239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#discussion_r553936411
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

Oh, also, just disabling tests for `dhall-json` with `dontCheck` might be the easiest thing to do, since then it probably wouldn't pull in any of the tasty dependencies.

You could just link to commercialhaskell/stackage#5795 in the code.
