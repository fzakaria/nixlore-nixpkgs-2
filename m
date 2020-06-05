From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Clean-up for some packages in `haskell-modules/configuration-common.nix`.
Date: Fri, 05 Jun 2020 01:28:24 +0000
Message-ID: <89513.rc435642022@nixpkgs.nixlore.dev>
In-Reply-To: <89513.patch.e12399c72bc3@nixpkgs.nixlore.dev>
References: <89513@nixpkgs.nixlore.dev> <89513.patch.e12399c72bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89513#discussion_r435642022
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -219,16 +219,7 @@ self: super: {
> [...]
> -  #   This is due to hnix currently having an upper bound of <0.5 on deriving-compat, works just fine with our current version 0.5.1 though
> -  # Does not support recent versions of "these".
> -  # https://github.com/haskell-nix/hnix/issues/514
> -  hnix =
> -    generateOptparseApplicativeCompletion "hnix" (
> -      dontCheck (doJailbreak (super.hnix.override { these = self.these_0_7_6; }))
> -    );
> +  hnix = dontCheck (super.hnix);

Could you do two things here:

- Remove `hnix` from the broken packages section in the `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`, since it is building now.
- Add a comment here why `dontCheck` is needed (if it makes sense).
