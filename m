From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: fix rustTarget for WASI
Date: Mon, 30 Sep 2024 08:24:36 +0000
Message-ID: <146274.rc1780647482@nixpkgs.nixlore.dev>
In-Reply-To: <146274.patch.19327eee10c3@nixpkgs.nixlore.dev>
References: <146274@nixpkgs.nixlore.dev> <146274.patch.19327eee10c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146274#discussion_r1780647482
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -384,8 +384,14 @@ let
> [...]
> -          in args.rust.rustcTarget or args.rustc.config
> -            or "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi.name}"}";
> +          in
> +            args.rust.rustcTarget or
> +            args.rustc.config or (
> +              # Rust uses `wasm32-wasi` rather than `wasm32-unknown-wasi`.
> +              if final.isWasi
> +              then "${cpu_}-wasi"

Shouldn't this be wasip1 or wasip2? wasm32-wasi is [deprecated](https://blog.rust-lang.org/2024/04/09/updates-to-rusts-wasi-targets.html).
