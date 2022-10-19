From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ormolu/fourmolu: Fix build on aarch64-darwin
Date: Wed, 19 Oct 2022 16:37:10 +0000
Message-ID: <196781.rc999702473@nixpkgs.nixlore.dev>
In-Reply-To: <196781.patch.e0f2f2b676c3@nixpkgs.nixlore.dev>
References: <196781@nixpkgs.nixlore.dev> <196781.patch.e0f2f2b676c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196781#discussion_r999702473
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -299,6 +299,15 @@ self: super: ({
>    # https://github.com/haskell-crypto/cryptonite/issues/360
>    cryptonite = appendPatch ./patches/cryptonite-remove-argon2.patch super.cryptonite;
>  
> +  # Build segfaults unless `fixity-th` is disabled.
> +  # https://github.com/tweag/ormolu/issues/927
> +  ormolu_0_5_0_1 = overrideCabal (drv: {
> +    libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];

note to anyone reviewing: this adds the library dependency because hackage2nix reifies the dependencies of "-ffixity-th", not "-f-fixity-th" (the latter adds file-embed as a dep)
