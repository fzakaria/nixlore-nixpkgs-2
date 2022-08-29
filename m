From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aptos: init at unstable-2022-08-26
Date: Mon, 29 Aug 2022 19:42:59 +0000
Message-ID: <188850.rc957730628@nixpkgs.nixlore.dev>
In-Reply-To: <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
References: <188850@nixpkgs.nixlore.dev> <188850.patch.85200fa38b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188850#discussion_r957730628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/aptos/default.nix b/pkgs/applications/blockchains/aptos/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +          rocksdb
> +          postgresql # libpq
> +          openssl # libssl
> +        ] ++ (
> +          lib.optional stdenv.isDarwin ([ libiconv ]
> +            ++ (with darwin.apple_sdk.frameworks; [ DiskArbitration Foundation ]))
> +        );
> +        strictDeps = true;

```suggestion
```
Already done here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L151
