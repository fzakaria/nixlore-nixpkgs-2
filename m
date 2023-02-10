From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Fri, 10 Feb 2023 17:58:37 +0000
Message-ID: <215400.rc1103060784@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1103060784
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-MqEErweIHHF8w7WANfh8OpzvS774aIfcfkEOwEofSqw=";
> +
> +  nativeBuildInputs = [ pkg-config openssl ];
> +
> +  buildInputs = [openssl pkg-config] ++ lib.optionals stdenv.isDarwin [
> +  ];

```suggestion
  buildInputs = [ openssl pkg-config ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];
```
