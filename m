From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Sat, 25 Dec 2021 10:52:43 +0000
Message-ID: <152055.rc775130244@nixpkgs.nixlore.dev>
In-Reply-To: <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r775130244
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # all the following are only needed for the checkphase
> +  # currently checkphase fails on some protobuff compilation
> +  # checkInputs = [ pkg-config ];
> +  # # Needed to get openssl-sys to use pkg-config.
> +  # OPENSSL_NO_VENDOR = 1;
> +  # OPENSSL_LIB_DIR = "${openssl.out}/lib";
> +  # OPENSSL_DIR="${lib.getDev openssl}";
> +  doCheck = false;

@happysalada I also had some troubles with running protobuf when building lighthouse.
See [here](https://github.com/NixOS/nixpkgs/blob/75a850f80a5d2bf5f9a331f81e089d0483c48daa/pkgs/applications/blockchains/lighthouse/default.nix#L57) for the settings I had to add.
