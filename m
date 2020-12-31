From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Thu, 31 Dec 2020 01:53:25 +0000
Message-ID: <108010.rc550374963@nixpkgs.nixlore.dev>
In-Reply-To: <108010.patch.cfce2908bcf3@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev> <108010.patch.cfce2908bcf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#discussion_r550374963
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

Why did you add `dontCheck` here?  `cryptohash-sha512` appears to currently be building even with the tests enabled.

Other than this, this PR looks good.
