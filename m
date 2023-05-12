From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeromq: add openpgm support
Date: Fri, 12 May 2023 03:55:16 +0000
Message-ID: <231403.rc1191880401@nixpkgs.nixlore.dev>
In-Reply-To: <231403.patch.4401bffe2d4f@nixpkgs.nixlore.dev>
References: <231403@nixpkgs.nixlore.dev> <231403.patch.4401bffe2d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231403#discussion_r1191880401
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeromq/4.x.nix b/pkgs/development/libraries/zeromq/4.x.nix
> @@ -12,12 +13,39 @@ stdenv.mkDerivation rec {
> [...]
> +    #
> +    # This patch will likely need to be removed next time the zeromq version
> +    # is bumped.
> +    lib.optional enableOpenPGM
> +      (fetchpatch {
> +        url = "https://github.com/zeromq/libzmq/commit/5381be6c71f2a34fea40a29c12e3f6f8dcf3bad2.patch";
> +        hash = "sha256-Wnmu0tlV3nWsnYWuXn6RtzVLNeHHTutnlPKGmZqV+oc=";
> +      });

Linking to this through github for posterity: https://github.com/zeromq/libzmq/pull/4546
