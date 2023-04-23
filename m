From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: init at unstable-2023-04-23
Date: Sun, 23 Apr 2023 20:18:16 +0000
Message-ID: <227834.rc1174637702@nixpkgs.nixlore.dev>
In-Reply-To: <227834.patch.66504778ce15@nixpkgs.nixlore.dev>
References: <227834@nixpkgs.nixlore.dev> <227834.patch.66504778ce15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227834#discussion_r1174637702
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-q9/VUWyrP/NsuLYY1+/5teYvDJGq646WbMXptnUUUyw=";
> +  };
> +
> +  cargoSha256 = "sha256-eyJ6gXFVnSC1aEt5YLl5rFoa3+M73smu5wJdAN15HQM=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ SystemConfiguration ];

```suggestion
  buildInputs = [
    openssl
  ]
  ++ lib.optional stdenv.isDarwin SystemConfiguration;
```
