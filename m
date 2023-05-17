From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Wed, 17 May 2023 06:57:01 +0000
Message-ID: <229867.rc1196028918@nixpkgs.nixlore.dev>
In-Reply-To: <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.patch.5fea47d66a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1196028918
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  RUSTFLAGS = "-C strip=symbols";
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  buildInputs = [ openssl ] ++
> +    lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Some tests fail, but Github Action ensures a proper build

Outside of nixpkgs CI is not relevant. Please write why tests fail (most likely due to network requests during tests or filesystem modifications).

If it is only a couple of tests that fail, those tests can be skipped. For example

https://github.com/NixOS/nixpkgs/blob/e6e389917a8c778be636e67a67ec958f511cc55d/pkgs/development/tools/rust/cargo-binstall/default.nix#L49-L54
