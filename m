From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: Jailbreak for GHC 9.*
Date: Fri, 02 Sep 2022 10:52:32 +0000
Message-ID: <189234.rc961551342@nixpkgs.nixlore.dev>
In-Reply-To: <189234@nixpkgs.nixlore.dev>
References: <189234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189234#discussion_r961551342
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -133,4 +133,9 @@ self: super: {
>  
>    # 2022-05-31: weeder 2.3.0 requires GHC 9.2
>    weeder = doDistribute self.weeder_2_3_1;
> +
> +  # 2022-09-01:
> +  # Restrictive upper bound on base.
> +  # Remove once version 1.* is released
> +  monad-bayes = doJailbreak super.monad-bayes;

Thanks for this PR!

If this type of change affects our current main version of GHC (and all future versions), then we generally just put it in `configuration-common.nix` instead of the compiler-specific files (like `configuration-ghc-9.0.x.nix` and `configuration-ghc-9.2.x.nix`.)

`doJailbreak` is particularly harmless as well, since it is unlikely to break the build for ghc-8s.

Would you be able to make this change?
