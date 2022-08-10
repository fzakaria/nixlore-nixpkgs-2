From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Wed, 10 Aug 2022 17:05:04 +0000
Message-ID: <185767.rc942698041@nixpkgs.nixlore.dev>
In-Reply-To: <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r942698041
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-8x2oTnFWDx+57OKamci78WRPh+dVBj6SKJALlOBHuSg=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];

The `libiconv` dependency can be dropped here -- it's [implicit on Darwin](https://github.com/NixOS/nixpkgs/blob/cff945d97b31d343f0d620c7fb0806d85b713c4a/pkgs/build-support/rust/build-rust-package/default.nix#L130).
