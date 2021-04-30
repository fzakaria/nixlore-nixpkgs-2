From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: init at 1.5.19
Date: Fri, 30 Apr 2021 09:13:55 +0000
Message-ID: <121009.rc623734070@nixpkgs.nixlore.dev>
In-Reply-To: <121009.rc623540820@nixpkgs.nixlore.dev>
References: <121009@nixpkgs.nixlore.dev> <121009.rc623540820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121009#discussion_r623734070
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  LLVM_CONFIG_PATH = "${llvm}/bin/llvm-config";
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
> +  # try to build RocksDB from source.
> +  ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
> +  ROCKSDB_LIB_DIR = "${rocksdb}/lib";

Done.

Note that this PR is a work in progress, the Rust binaries build now, but the `cargo-bpf` tools refer to the BPF SDK which is not yet packaged. (Upstream there’s a script that downloads prebuilt binaries from GitHub, the binaries include a patched Rust + LLVM toolchain.)
