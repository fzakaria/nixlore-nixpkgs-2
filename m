From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replibyte: init at 0.9.7
Date: Sun, 04 Sep 2022 15:23:32 +0000
Message-ID: <189473.rc962331504@nixpkgs.nixlore.dev>
In-Reply-To: <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
References: <189473@nixpkgs.nixlore.dev> <189473.patch.de1dbd7a0219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189473#discussion_r962331504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/replibyte/default.nix b/pkgs/development/tools/database/replibyte/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      sha256 = "sha256-v95V4pl/2WN2do2SLVTJIO+5J7esqhC2BZaGBEtDhe0=";
> +    })
> +  ];
> +
> +  cargoSha256 = "sha256-Y9CXpJTY/uszAVAbafa2+FumWKWFGaOLhK1FY+Nc+EU=";
> +
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ Security ];
```
