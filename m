From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Mon, 10 Jan 2022 09:58:43 +0000
Message-ID: <152055.rc781037301@nixpkgs.nixlore.dev>
In-Reply-To: <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r781037301
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ protobuf ];
> +  buildInputs = lib.optionals stdenv.isLinux [ pkg-config udev zlib ] ++ lib.optionals stdenv.isDarwin [ IOKit Security AppKit ];
> +
> +  # check phase fails
> +  # on darwin with missing framework System. This framework is not available in nixpkgs
> +  # on linux with some librocksdb-sys compilation error
> +  doCheck = false;
> +  checkInputs = [ pkg-config rustfmt ];

This and all of the settings below can be removed now that `doCheck = false`, right? I think it’s better to omit them for now since they don’t do anything, than to keep them where they may confuse others about their purpose.
