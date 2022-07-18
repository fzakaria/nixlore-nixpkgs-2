From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: mark as unbroken on darwin
Date: Mon, 18 Jul 2022 03:18:54 +0000
Message-ID: <180914.c1186719315@nixpkgs.nixlore.dev>
In-Reply-To: <180914@nixpkgs.nixlore.dev>
References: <180914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180914#issuecomment-1186719315
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing during checkPhase so you could disable them on darwin.

If you have the time then could you search for why the error is happening.

For the record here is the whole log
```


 id: macstadium-x86-44911507 ╱ system: x86_64-darwin ╱
Cannot nix-instantiate `gifski.passthru.tests' because:
error: attribute 'tests' in selection path 'gifski.passthru.tests' not found
this derivation will be built:
  /nix/store/z4zaw0w2zj3kzy8pjvdjh8dkw8nw1sf2-gifski-1.6.4.drv
these 2 paths will be fetched (11.20 MiB download, 11.53 MiB unpacked):
  /nix/store/pwbi91wkw03kmnqnxlvxvbi32aiv79sn-gifski-1.6.4-vendor.tar.gz
  /nix/store/w6irvsw5hjdq0a1nwamzhkly5a94mlr6-source
copying path '/nix/store/pwbi91wkw03kmnqnxlvxvbi32aiv79sn-gifski-1.6.4-vendor.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/w6irvsw5hjdq0a1nwamzhkly5a94mlr6-source' from 'https://cache.nixos.org'...
building '/nix/store/z4zaw0w2zj3kzy8pjvdjh8dkw8nw1sf2-gifski-1.6.4.drv'...
unpacking sources
unpacking source archive /nix/store/w6irvsw5hjdq0a1nwamzhkly5a94mlr6-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/pwbi91wkw03kmnqnxlvxvbi32aiv79sn-gifski-1.6.4-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-gifski-1.6.4.drv-0/source//Cargo.lock and /private/tmp/nix-build-gifski-1.6.4.drv-0/gifski-1.6.4-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/bin/c++ cargo build -j 1 --target x86_64-apple-darwin --frozen --release
   Compiling autocfg v1.0.1
   Compiling libc v0.2.112
   Compiling cfg-if v1.0.0
   Compiling crossbeam-utils v0.8.6
   Compiling lazy_static v1.4.0
   Compiling version_check v0.9.4
   Compiling once_cell v1.9.0
   Compiling crossbeam-epoch v0.9.6
   Compiling rayon-core v1.9.1
   Compiling scopeguard v1.1.0
   Compiling bytemuck v1.7.3
   Compiling crc32fast v1.3.0
   Compiling cc v1.0.72
   Compiling adler v1.0.2
   Compiling unicode-width v0.1.9
   Compiling either v1.6.1
   Compiling color_quant v1.1.0
   Compiling weezl v0.1.5
   Compiling arrayvec v0.7.2
   Compiling imgref v1.9.1
   Compiling strsim v0.8.0
   Compiling ansi_term v0.12.1
   Compiling bitflags v1.3.2
   Compiling vec_map v0.8.2
   Compiling dunce v1.0.2
   Compiling quick-error v2.0.1
   Compiling wild v2.0.4
   Compiling natord v1.0.9
   Compiling memoffset v0.6.5
   Compiling miniz_oxide v0.4.4
   Compiling num-traits v0.2.14
   Compiling rayon v1.5.1
   Compiling ahash v0.7.6
   Compiling thread_local v1.1.3
   Compiling rgb v0.8.31
   Compiling gifsicle v1.92.5
   Compiling textwrap v0.11.0
   Compiling gif v0.11.3
   Compiling gif-dispose v3.1.1
   Compiling getrandom v0.2.4
   Compiling num_cpus v1.13.1
   Compiling atty v0.2.14
   Compiling time v0.1.43
   Compiling crossbeam-channel v0.5.2
   Compiling flate2 v1.0.22
   Compiling noisy_float v0.2.0
   Compiling clap v2.34.0
   Compiling pbr v1.0.4
   Compiling crossbeam-deque v0.8.1
   Compiling hashbrown v0.11.2
   Compiling fallible_collections v0.4.4
   Compiling resize v0.7.2
   Compiling lodepng v3.5.0
   Compiling imagequant v4.0.0-beta.7
   Compiling gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)
    Finished release [optimized] target(s) in 1m 39s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 40 seconds
running tests
Executing cargoCheckHook
++ cargo test -j 1 --release --target x86_64-apple-darwin --frozen -- --test-threads=1
warning: output filename collision.
The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.rlib
The targets should have unique names.
Consider changing their names to be unique or compiling them separately.
This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
warning: output filename collision.
The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.a
The targets should have unique names.
Consider changing their names to be unique or compiling them separately.
This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
warning: output filename collision.
The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.dylib
The targets should have unique names.
Consider changing their names to be unique or compiling them separately.
This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
warning: output filename collision.
The lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)` has the same output filename as the lib target `gifski` in package `gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)`.
Colliding filename is: /private/tmp/nix-build-gifski-1.6.4.drv-0/source/target/x86_64-apple-darwin/release/deps/libgifski.dylib.dSYM
The targets should have unique names.
Consider changing their names to be unique or compiling them separately.
This may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>.
   Compiling cfg-if v1.0.0
   Compiling lazy_static v1.4.0
   Compiling once_cell v1.9.0
   Compiling bytemuck v1.7.3
   Compiling scopeguard v1.1.0
   Compiling adler v1.0.2
   Compiling color_quant v1.1.0
   Compiling weezl v0.1.5
   Compiling either v1.6.1
   Compiling unicode-width v0.1.9
   Compiling strsim v0.8.0
   Compiling vec_map v0.8.2
   Compiling ansi_term v0.12.1
   Compiling arrayvec v0.7.2
   Compiling bitflags v1.3.2
   Compiling imgref v1.9.1
   Compiling quick-error v2.0.1
   Compiling wild v2.0.4
   Compiling dunce v1.0.2
   Compiling natord v1.0.9
   Compiling thread_local v1.1.3
   Compiling rgb v0.8.31
   Compiling gif v0.11.3
   Compiling textwrap v0.11.0
   Compiling libc v0.2.112
   Compiling crossbeam-utils v0.8.6
   Compiling crc32fast v1.3.0
   Compiling gif-dispose v3.1.1
   Compiling getrandom v0.2.4
   Compiling num_cpus v1.13.1
   Compiling atty v0.2.14
   Compiling time v0.1.43
   Compiling memoffset v0.6.5
   Compiling num-traits v0.2.14
   Compiling miniz_oxide v0.4.4
   Compiling crossbeam-channel v0.5.2
   Compiling gifsicle v1.92.5
   Compiling ahash v0.7.6
   Compiling clap v2.34.0
   Compiling crossbeam-epoch v0.9.6
   Compiling noisy_float v0.2.0
   Compiling flate2 v1.0.22
   Compiling pbr v1.0.4
   Compiling hashbrown v0.11.2
   Compiling crossbeam-deque v0.8.1
   Compiling fallible_collections v0.4.4
   Compiling rayon-core v1.9.1
   Compiling resize v0.7.2
   Compiling lodepng v3.5.0
   Compiling rayon v1.5.1
   Compiling imagequant v4.0.0-beta.7
   Compiling gifski v1.6.4 (/private/tmp/nix-build-gifski-1.6.4.drv-0/source)
error: the crate `gifski` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `quick_error` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `imagequant` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `fallible_collections` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `hashbrown` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `ahash` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `once_cell` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `getrandom` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `cfg_if` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `libc` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `rgb` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `bytemuck` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `arrayvec` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `rayon` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `either` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `rayon_core` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `crossbeam_channel` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `crossbeam_utils` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `lazy_static` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `crossbeam_deque` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `crossbeam_epoch` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `scopeguard` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `memoffset` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `num_cpus` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `thread_local` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `noisy_float` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `num_traits` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `imgref` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `pbr` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `time` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `gifsicle` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `gif` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `color_quant` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `weezl` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `gif_dispose` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `resize` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `lodepng` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `flate2` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `crc32fast` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `miniz_oxide` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: the crate `adler` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
error: could not compile `gifski` due to 41 previous errors
error: builder for '/nix/store/z4zaw0w2zj3kzy8pjvdjh8dkw8nw1sf2-gifski-1.6.4.drv' failed with exit code 101;
       last 10 log lines:
       >
       > error: the crate `flate2` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
       >
       > error: the crate `crc32fast` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
       >
       > error: the crate `miniz_oxide` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
       >
       > error: the crate `adler` is compiled with the panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
       >
       > error: could not compile `gifski` due to 41 previous errors
       For full logs, run 'nix log /nix/store/z4zaw0w2zj3kzy8pjvdjh8dkw8nw1sf2-gifski-1.6.4.drv'.

```
