From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: fix rustTarget for WASI
Date: Mon, 30 Sep 2024 19:18:15 +0000
Message-ID: <146274.rc1781629259@nixpkgs.nixlore.dev>
In-Reply-To: <146274.rc1780647482@nixpkgs.nixlore.dev>
References: <146274@nixpkgs.nixlore.dev> <146274.rc1780647482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146274#discussion_r1781629259
X-GitHub-Login: oxalica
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

Updated.
