From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.51.0 -> 1.52.0
Date: Sat, 08 May 2021 12:16:15 +0000
Message-ID: <122110.rc628743947@nixpkgs.nixlore.dev>
In-Reply-To: <122110.rc628713387@nixpkgs.nixlore.dev>
References: <122110@nixpkgs.nixlore.dev> <122110.rc628713387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122110#discussion_r628743947
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -117,7 +118,9 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
>      rustc
>    ];
>  
> -  buildInputs = buildInputs ++ lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
> +  buildInputs = buildInputs
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]

These crate overrides are for `buildRustCrate` (e.g. `crate2nix`) and not `buildRustPackage`.

`buildRustPackage` currently does not have such functionality, since the dependencies cannot be determined at Nix eval time. You can only get a rough approximation of the dependencies once you have `Cargo.lock` file or a full dependency graph once you retrieve all dependencies and evaluate their `Cargo.toml` files (since dependencies can change depending on active features).

(`buildRustCrate`-based approaches create all the metadata ahead of time, so overrides per crate work for that approach.)
