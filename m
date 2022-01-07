From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Fri, 07 Jan 2022 10:44:10 +0000
Message-ID: <152055.c1007310371@nixpkgs.nixlore.dev>
In-Reply-To: <152055@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#issuecomment-1007310371
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Binaries

I needed to add `profobuf` to `nativeBuildInputs` (for `protoc` which is needed to compile the `prost-build` crate). After that the binary could be built, but the tests not yet.

#### Tests

I added `llvm` and `llvmPackages.libclang.lib` and `rocksdb` to `checkInputs`, and the following `preCheck`:
```nix
  preBuild = ''
    export LLVM_CONFIG_PATH="${llvm}/bin/llvm-config";
    export LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";
    # Used by build.rs in the rocksdb-sys crate. If we don't set these, it would
    # try to build RocksDB from source.
    export ROCKSDB_INCLUDE_DIR="${rocksdb}/include";
    export ROCKSDB_LIB_DIR="${rocksdb}/lib";
  '';
```

This made some progress, but now building `rocksdb-sys` fails:

```
error: failed to run custom build command for `librocksdb-sys v6.20.3`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/librocksdb-sys-966b98292a2d40a1/build-script-build` (exit status: 101)
  --- stderr
  /nix/store/9bps2z67qs1mghyvk8pb6qxpwf8jpfby-rocksdb-6.26.1/include/rocksdb/c.h:65:10: fatal error: 'stdarg.h' file not found
  /nix/store/9bps2z67qs1mghyvk8pb6qxpwf8jpfby-rocksdb-6.26.1/include/rocksdb/c.h:65:10: fatal error: 'stdarg.h' file not found, err: true
  thread 'main' panicked at 'unable to generate rocksdb bindings: ()', /build/solana-testnet-cli-1.9.2-vendor.tar.gz/librocksdb-sys/build.rs:44:10
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

That header is provided in `${llvmPackages.libclang.lib}/lib/clang/${llvmPackages.libclan.version}/include`, but adding that to the include path seems like the wrong way to go, I suspect it’s not using the right compiler, but I don’t really have time to go down this rabbit hole right now. Maybe for now it’s best to just disable the tests.

#### Package name

> let me know what you think about having solana-mainnet and solana-testnet rather than the versions.

I have no strong opinion on this, we have both numbered and named cases in Nixpkgs already (e.g. `python{38,39}`, but also `nginx{Stable,Mainline}`. In all cases we do also have one without the suffix, so I would also add a `solana` package that is an alias for `solana-mainnet`.
