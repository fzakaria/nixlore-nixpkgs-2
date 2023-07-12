From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Wed, 12 Jul 2023 18:34:14 +0000
Message-ID: <242442.rc1261585261@nixpkgs.nixlore.dev>
In-Reply-To: <242442.patch.6f7817837894@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.patch.6f7817837894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1261585261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-hx0dYZVpAHzQyLzC8l47y7rIC7eoM9H1bYDTlxKkp1g=";
> +
> +  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [ openssl ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security CoreFoundation ]);

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security CoreFoundation ]);
```
