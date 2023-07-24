From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixci: init at 0.1.3
Date: Mon, 24 Jul 2023 19:40:28 +0000
Message-ID: <244487.rc1272676625@nixpkgs.nixlore.dev>
In-Reply-To: <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev> <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487#discussion_r1272676625
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-sM/1G1mf+msWbG4CX/pZNt4FmSKR2hWXdcq5h7W1AM0=";
> +  };
> +
> +  cargoSha256 = "sha256-PKBNQKuWV4PE7iSKr+LugayroFjDBT4/vyyjJiw/E+I=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libiconv openssl ]
> +    ++ lib.optional stdenv.isDarwin Security;

```suggestion
    ++ lib.optionals stdenv.isDarwin [ Security ];
```
