From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sea-orm-cli: init at 0.9.1
Date: Sun, 07 Aug 2022 23:09:54 +0000
Message-ID: <183971.rc939734696@nixpkgs.nixlore.dev>
In-Reply-To: <183971.patch.25e9cf3d503b@nixpkgs.nixlore.dev>
References: <183971@nixpkgs.nixlore.dev> <183971.patch.25e9cf3d503b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183971#discussion_r939734696
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sea-orm-cli/default.nix b/pkgs/development/tools/rust/sea-orm-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-OEsUNicNRfXUctpuVAb/3Raa+x6qeg9Mtx9FtHzBcjw=";
> +  };
> +
> +  cargoSha256 = "sha256-aiUk+3Ppn+AgezNnK7s3AlmFTduH8stg3oxHbbczBE0=";
> +
> +  cargoBuildFlags = [ "--bin" pname ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration ];

It looks like it's missing openssl for linux support.
```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ]
    ++  lib.optionals stdenv.isDarwin [ SystemConfiguration ];
```
