From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: init at 0.4.3
Date: Wed, 17 Aug 2022 17:22:17 +0000
Message-ID: <185388.rc948231163@nixpkgs.nixlore.dev>
In-Reply-To: <185388.patch.e5cc482c7f8b@nixpkgs.nixlore.dev>
References: <185388@nixpkgs.nixlore.dev> <185388.patch.e5cc482c7f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185388#discussion_r948231163
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rathole/default.nix b/pkgs/tools/networking/rathole/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-gqWgx03mUk6+9K4Yw5PHEBwFxsOR+48wvngT+wQnN1k=";
> +  };
> +
> +  cargoSha256 = "sha256-dafOgZtiszkoi97PpAVMtdvJd5O3EK9hDVNLJ32FYzE=";
> +  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin [Security CoreServices];
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ CoreServices ];

  __darwinAllowLocalNetworking = true;
```

A better order is `nativeBuildInputs` and then `buildInputs`.

`__darwinAllowLocalNetworking` is needed to build with darwin sandbox enabled.
