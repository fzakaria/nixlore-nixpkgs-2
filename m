From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Thu, 23 Mar 2023 14:24:14 +0000
Message-ID: <215400.rc1146281419@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1146281419
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-w/9W4DXbh4G5DZ8IGUz4nN3LEjHhL7HgybHqODMFzHw=";
> +
> +  nativeBuildInputs = [ pkg-config openssl ];
> +
> +  buildInputs = [ openssl pkg-config ] ++ lib.optionals stdenv.isDarwin [
> +    Security

For the build to succeed on Darwin, `CoreServices` are needed as a `buildInput` as well. Coincidentally, they are the only package dependencies needed, `openssl` and `pkg-config` can be wrapped in `lib.optionals. stdenv.isLinux`. At least on `aarch64-darwin` that I tested it on.
