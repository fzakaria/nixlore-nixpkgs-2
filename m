From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsonpath: init at 0.3.2
Date: Tue, 28 Mar 2023 16:43:15 +0000
Message-ID: <223333.rc1150897852@nixpkgs.nixlore.dev>
In-Reply-To: <223333.rc1150388134@nixpkgs.nixlore.dev>
References: <223333@nixpkgs.nixlore.dev> <223333.rc1150388134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223333#discussion_r1150897852
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rsonpath/default.nix b/pkgs/development/tools/misc/rsonpath/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Blazing fast Rust JSONPath query engine";
> +    homepage = "https://github.com/v0ldek/rsonpath";
> +    changelog = "https://github.com/v0ldek/rsonpath/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];
> +    # build fails on platforms without simd support, even when withSimd = false

aarch64-linux:
```rust
unpacking sources
unpacking source archive /nix/store/cvqi0dxgh73yqgbiw458rafw3g90ixbz-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/yw7kbgfrb08k539vf98sgxck2fa1d03h-rsonpath-0.3.2-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rsonpath-0.3.2-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Executing cargoBuildHook
++ env CC_aarch64-unknown-linux-gnu=/nix/store/l7dl288f0hv1ckyyh05x1v3am127pk0g-gcc-wrapper-12.2.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/l7dl288f0hv1ckyyh05x1v3am127pk0g-gcc-wrapper-12.2.0/bin/c++ CC_aarch64-unknown-linux-gnu=/nix/store/l7dl288f0hv1ckyyh05x1v3am127pk0g-gcc-wrapper-12.2.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/l7dl288f0hv1ckyyh05x1v3am127pk0g-gcc-wrapper-12.2.0/bin/c++ cargo build -j 80 --target aarch64-unknown-linux-gnu --frozen --release --no-default-features --features=default-optimizations
   Compiling libc v0.2.139
   Compiling proc-macro2 v1.0.51
   Compiling unicode-ident v1.0.6
   Compiling quote v1.0.23
   Compiling cfg-if v1.0.0
   Compiling syn v1.0.107
   Compiling eyre v0.6.8
   Compiling version_check v0.9.4
   Compiling memchr v2.5.0
   Compiling getrandom v0.1.16
   Compiling io-lifetimes v1.0.5
   Compiling rustix v0.36.8
   Compiling ppv-lite86 v0.2.17
   Compiling lazy_static v1.4.0
   Compiling log v0.4.17
   Compiling once_cell v1.17.0
   Compiling indenter v0.3.3
   Compiling linux-raw-sys v0.1.4
   Compiling bitflags v1.3.2
   Compiling cc v1.0.79
   Compiling thiserror v1.0.38
   Compiling time-core v0.1.0
   Compiling adler v1.0.2
   Compiling gimli v0.27.1
   Compiling itoa v1.0.5
   Compiling os_str_bytes v6.4.1
   Compiling num_threads v0.1.6
   Compiling rustc-demangle v0.1.21
   Compiling minimal-lexical v0.2.1
   Compiling heck v0.4.1
   Compiling replace_with v0.1.7
   Compiling owo-colors v3.5.0
   Compiling smallvec v1.10.0
   Compiling strsim v0.10.0
   Compiling termcolor v1.2.0
   Compiling time-macros v0.2.6
   Compiling miniz_oxide v0.6.2
   Compiling clap_lex v0.3.1
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling object v0.30.3
   Compiling nom v7.1.3
   Compiling rsonpath-lib v0.3.2 (/build/source/crates/rsonpath-lib)
warning: Building rsonpath without SIMD support, expect lower performance.
   Compiling backtrace v0.3.67
   Compiling atty v0.2.14
   Compiling page_size v0.4.2
   Compiling time v0.3.17
   Compiling colored v2.0.0
   Compiling aligners v0.0.10
error: Target architecture is not supported by SIMD features of this crate. Disable the default `simd` feature.
  --> /build/rsonpath-0.3.2-vendor.tar.gz/aligners/src/alignment/simd.rs:49:17
   |
49 |                 compile_error!("Target architecture is not supported by SIMD features of this crate. Disable the default `simd` feature.");
   |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

   Compiling rand_core v0.5.1
error: could not compile `aligners` due to previous error
warning: build failed, waiting for other jobs to finish...
```

aarch64-darwin:

```rust
unpacking sources
unpacking source archive /nix/store/cvqi0dxgh73yqgbiw458rafw3g90ixbz-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/yw7kbgfrb08k539vf98sgxck2fa1d03h-rsonpath-0.3.2-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-rsonpath-0.3.2.drv-0/source/Cargo.lock and /private/tmp/nix-build-rsonpath-0.3.2.drv-0/rsonpath-0.3.2-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Executing cargoBuildHook
++ env CC_aarch64-apple-darwin=/nix/store/cy78am69kj3d2r286rd7wg0cv48gqa3z-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/cy78am69kj3d2r286rd7wg0cv48gqa3z-clang-wrapper-11.1.0/bin/c++ CC_aarch64-apple-darwin=/nix/store/cy78am69kj3d2r286rd7wg0cv48gqa3z-clang-wrapper-11.1.0/bin/cc CXX_aarch64-apple-darwin=/nix/store/cy78am69kj3d2r286rd7wg0cv48gqa3z-clang-wrapper-11.1.0/bin/c++ cargo build -j 8 --target aarch64-apple-darwin --frozen --release --no-default-features --features=default-optimizations
   Compiling libc v0.2.139
   Compiling proc-macro2 v1.0.51
   Compiling unicode-ident v1.0.6
   Compiling quote v1.0.23
   Compiling cfg-if v1.0.0
   Compiling syn v1.0.107
   Compiling eyre v0.6.8
   Compiling version_check v0.9.4
   Compiling memchr v2.5.0
   Compiling getrandom v0.1.16
   Compiling io-lifetimes v1.0.5
   Compiling proc-macro-error-attr v1.0.4
   Compiling rustix v0.36.8
   Compiling proc-macro-error v1.0.4
   Compiling rand_core v0.5.1
   Compiling errno v0.2.8
   Compiling lazy_static v1.4.0
   Compiling log v0.4.17
   Compiling once_cell v1.17.0
   Compiling cc v1.0.79
   Compiling indenter v0.3.3
   Compiling ppv-lite86 v0.2.17
   Compiling bitflags v1.3.2
   Compiling rand_chacha v0.2.2
   Compiling adler v1.0.2
   Compiling thiserror v1.0.38
   Compiling gimli v0.27.1
   Compiling time-core v0.1.0
   Compiling time-macros v0.2.6
   Compiling miniz_oxide v0.6.2
   Compiling rsonpath-lib v0.3.2 (/private/tmp/nix-build-rsonpath-0.3.2.drv-0/source/crates/rsonpath-lib)
   Compiling rand v0.7.3
   Compiling page_size v0.4.2
   Compiling num_threads v0.1.6
   Compiling backtrace v0.3.67
   Compiling atty v0.2.14
   Compiling object v0.30.3
   Compiling rustc-demangle v0.1.21
   Compiling os_str_bytes v6.4.1
   Compiling heck v0.4.1
   Compiling minimal-lexical v0.2.1
   Compiling itoa v1.0.5
   Compiling time v0.3.17
   Compiling nom v7.1.3
   Compiling clap_lex v0.3.1
   Compiling colored v2.0.0
   Compiling addr2line v0.19.0
warning: Building rsonpath without SIMD support, expect lower performance.
   Compiling aligners v0.0.10
   Compiling terminal_size v0.2.3
error: Target architecture is not supported by SIMD features of this crate. Disable the default `simd` feature.
  --> /private/tmp/nix-build-rsonpath-0.3.2.drv-0/rsonpath-0.3.2-vendor.tar.gz/aligners/src/alignment/simd.rs:49:17
   |
49 |                 compile_error!("Target architecture is not supported by SIMD features of this crate. Disable the default `simd` feature.");
   |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

   Compiling is-terminal v0.4.3
error: could not compile `aligners` due to previous error
warning: build failed, waiting for other jobs to finish...
```
