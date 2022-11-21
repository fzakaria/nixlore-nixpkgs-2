From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fixes
Date: Mon, 21 Nov 2022 13:49:25 +0000
Message-ID: <202050.rc1028063097@nixpkgs.nixlore.dev>
In-Reply-To: <202050.patch.ea84ce759368@nixpkgs.nixlore.dev>
References: <202050@nixpkgs.nixlore.dev> <202050.patch.ea84ce759368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202050#discussion_r1028063097
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1031,17 +1031,13 @@ self: super: {
> [...]
> -            # incorrectly(?) failing:
> -            # https://github.com/sol/hpack/issues/528
> -            hpack = dontCheck self.hpack_0_35_0;
>            })));
>  
> +  # dontCheck is used because one of the hpack tests appears to be
> +  # incorrectly(?) failing:
> +  # https://github.com/sol/hpack/issues/528

Fixed this so we can still run the test suite: 51990439e92
