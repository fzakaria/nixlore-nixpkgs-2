From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Mon, 10 Jan 2022 09:48:59 +0000
Message-ID: <152055.rc781029869@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc775130244@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc775130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r781029869
X-GitHub-Login: ruuda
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

Just adding `protobuf` to the `nativeBuildInputs` was enough to make it compile in this case.
