From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 06:48:40 +0000
Message-ID: <96141.rc475375949@nixpkgs.nixlore.dev>
In-Reply-To: <96141.rc475350122@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev> <96141.rc475350122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141#discussion_r475375949
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -94,4 +94,12 @@ self: super: {
> [...]
> +
> +  # ghcjs 8.6.x relies on shelly < 1.9.0 (default is 1.9.0 in current package set, adding 1.8.1).
> +  shelly_1_8_1 = super.callCabal2nix "shelly" (pkgs.fetchFromGitHub {
> +    owner = "gregwebs";
> +    repo = "Shelly.hs";
> +    rev = "d0a185c7dee96820fc3652e7603d81a28276d76c";
> +    sha256 = "173msjlq6yxpvd3900ajmd8znyg9kfg5csbxbiz4m7hvxkg8kbkn";
> +  }) {};

Unfortunately we can't use `callCabal2nix` in nixpkgs because it uses [IFD](https://blog.hercules-ci.com/2019/08/30/native-support-for-import-for-derivation/).

You can see the evaluation error from ofborg because of this: https://gist.github.com/GrahamcOfBorg/cb6535e42601174683b297b6d80b9fcd

---------------------------------------

Instead, you'll have to add `shell ==1.8.1` as an `extra-package` in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.  You'll also have to submit this PR to the `haskell-updates` branch instead of `master`.
