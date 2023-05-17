From: "flemzord" <flemzord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Wed, 17 May 2023 10:13:51 +0000
Message-ID: <229867.rc1196265711@nixpkgs.nixlore.dev>
In-Reply-To: <229867.rc1196028918@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.rc1196028918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1196265711
X-GitHub-Login: flemzord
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

I added more information in my message. The tests use an internet connection to install packages like NodeJS.
