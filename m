From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-wasi: init at 0.1.26
Date: Tue, 16 Aug 2022 13:11:00 +0000
Message-ID: <186725.rc946759033@nixpkgs.nixlore.dev>
In-Reply-To: <186725.patch.e96c8dfc6204@nixpkgs.nixlore.dev>
References: <186725@nixpkgs.nixlore.dev> <186725.patch.e96c8dfc6204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186725#discussion_r946759033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-wasi/default.nix b/pkgs/development/tools/rust/cargo-wasi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  cargoSha256 = "sha256-L4vRLYm1WaCmA4bGyY7D0yxXuqxGSHMMD/wlY8+MgPk=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs =
> +    lib.optionals stdenv.isDarwin [ Security ] ++
> +    lib.optionals stdenv.isLinux [ openssl ];

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ Security ];
```
