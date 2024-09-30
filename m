From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: fix rustTarget for WASI
Date: Mon, 30 Sep 2024 08:02:37 +0000
Message-ID: <146274.rc1780617144@nixpkgs.nixlore.dev>
In-Reply-To: <146274.patch.19327eee10c3@nixpkgs.nixlore.dev>
References: <146274@nixpkgs.nixlore.dev> <146274.patch.19327eee10c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146274#discussion_r1780617144
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -384,7 +384,11 @@ let
>              }.${cpu.name} or cpu.name;
>              vendor_ = final.rust.platform.vendor;
>            # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
> -          in args.rust.rustcTarget or args.rustc.config
> +          in
> +          # Rust uses `wasm32-wasi` rather than `wasm32-unknown-wasi`.
> +          if final.isWasi
> +          then "${cpu_}-wasi"

This is in the wrong place, as it currently takes precedence over explicit overrides from the user.  It should be after the `or`.
