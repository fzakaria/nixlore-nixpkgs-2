From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.5.0 -> 0.6.0
Date: Fri, 11 Aug 2023 06:23:01 +0000
Message-ID: <248409.rc1290938378@nixpkgs.nixlore.dev>
In-Reply-To: <248409.rc1290657953@nixpkgs.nixlore.dev>
References: <248409@nixpkgs.nixlore.dev> <248409.rc1290657953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248409#discussion_r1290938378
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -37,8 +37,8 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> -  ROCKSDB_INCLUDE_DIR = "${rocksdb_6_23}/include";
> -  ROCKSDB_LIB_DIR = "${rocksdb_6_23}/lib";
> +  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
> +  ROCKSDB_LIB_DIR = "${rocksdb}/lib";

I applied your `env` change but I don't think `buildInputs` is sufficient because the `rocksdb-sys` crate's `build.rs` doesn't seem to use `pkg-config`: https://github.com/rust-rocksdb/rust-rocksdb/blob/v0.21.0/librocksdb-sys/build.rs
