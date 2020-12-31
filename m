From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Thu, 31 Dec 2020 02:03:19 +0000
Message-ID: <108010.rc550376212@nixpkgs.nixlore.dev>
In-Reply-To: <108010.rc550374963@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev> <108010.rc550374963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#discussion_r550376212
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -816,7 +819,7 @@ self: super: {
>    # See https://github.com/haskell-hvr/cryptohash-sha512/pull/3
>    # , https://github.com/haskell-hvr/cryptohash-sha512/issues/4
>    # and https://github.com/haskell-hvr/cryptohash-sha512/pull/5
> -  cryptohash-sha512 = doJailbreak super.cryptohash-sha512;
> +  cryptohash-sha512 = dontCheck (doJailbreak super.cryptohash-sha512);

Oh, I see the explanation is in the commit.

Could you add this explanation in a comment above this line?  Also, ideally link to an issue upstream where the nix maintainers can track the status of this.  (Although it seems like cryptohash-sha512 has been somewhat abandoned?)

> base16-bytestring had new epoch (1.0) 3 month ago which fixed the old return type to normal `Either String ByteString`. `cryptohash-sha512` is stale for ~10-11 months and testsuite does not support the new `base16-bytesting` releases.

Ah, I guess this new version of base16-bytestring hasn't made its way to the Stackage nightlies yet, which is why cryptohash-sha512 doesn't yet need `dontCheck`: https://github.com/commercialhaskell/stackage/issues/5649
