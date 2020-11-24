From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 14:20:33 +0000
Message-ID: <104770.rc529580398@nixpkgs.nixlore.dev>
In-Reply-To: <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529580398
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -826,6 +832,17 @@ self: super: {
> [...]
> +    buildTools = [
> +      (super.callHackageDirect
> +        {
> +          pkg = "happy";
> +          ver = "1.19.12";
> +          sha256 = "0n1ri85hf1h9q5pwvfnddc79ahr9bk7hz8kirzrlyb81qzc3lpc9";
> +        }
> +        { })

What is the problem with `happy`?  Does `config-value` need an older or a newer version?

In general, things using IFD won't work in nixpkgs because of hydra, so you won't be able to use `callHackageDirect` for this.

The `extra-packages` section in `configuration-hackage2nix.yaml` lets you define new packages that our Haskell stuff will generate and provide if you need some other version of `happy`.
