From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.60.0 -> 1.61.0
Date: Sat, 21 May 2022 21:19:33 +0000
Message-ID: <173631.c1133769831@nixpkgs.nixlore.dev>
In-Reply-To: <173631@nixpkgs.nixlore.dev>
References: <173631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173631#issuecomment-1133769831
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the ones which work on master darwin-aarch64 but were broken according to `nixpkgs-review`, and which appear to be Rust-related. Apparently I can't hide the above comments containing the ones which are broken on master, or which nix-review thinks are newly broken but don't appear to be Rust-related.

Ignore if desired.

elfcat (works on master):
```
error: builder for '/nix/store/47mrd63jml82bcj4axbr6wg81h8bhgyz-elfcat-0.1.7-vendor.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > There is no dependency to vendor in this project.
       > Traceback (most recent call last):
       >   File "/nix/store/vnifbm7k6jxf3r0r2a7gpwp7ihsp9dw7-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
       >     main()
       >   File "/nix/store/vnifbm7k6jxf3r0r2a7gpwp7ihsp9dw7-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
       >     assert list(data.keys()) == ["source"]
       > AssertionError
```
----

cargo-generate (works on master):
```
error: builder for '/nix/store/xd6gikpdzfwvrgfmncy5bysigwznaxpv-cargo-generate-0.12.0.drv' failed with exit code 101;
       last 10 log lines:
       >     = note: consider importing this function:
       >             std::env::args
       >
       >    Compiling liquid-core v0.23.2
       >    Compiling liquid-lib v0.23.1
       >    Compiling git2 v0.13.25
       >    Compiling liquid v0.23.1
       > For more information about this error, try `rustc --explain E0425`.
       > error: could not compile `rhai` due to 47 previous errors
       > warning: build failed, waiting for other jobs to finish...
```
More specifically:
```
error[E0425]: cannot find value `args` in this scope
   --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/arithmetic.rs:238:45
    |
238 | gen_signed_functions!(signed_numbers => i8, i16, i32);
    |                                             ^^^ not found in this scope
    |
    = note: consider importing this function:
            std::env::args

error[E0425]: cannot find value `args` in this scope
  --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/logic.rs:85:29
   |
85 | gen_cmp_functions!(float => f32);
   |                             ^^^ not found in this scope
   |
   = note: consider importing this function:
           std::env::args

error[E0425]: cannot find value `args` in this scope
   --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/math_basic.rs:528:66
    |
528 | gen_conversion_as_functions!(num_128_to_float => to_float (i128, u128) -> FLOAT);
    |                                                                  ^^^^ not found in this scope
    |
    = note: consider importing this function:
            std::env::args

error[E0425]: cannot find value `args` in this scope
   --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/math_basic.rs:530:54
    |
530 | gen_conversion_as_functions!(basic_to_int => to_int (char) -> INT);
    |                                                      ^^^^ not found in this scope
    |
    = note: consider importing this function:
            std::env::args

error[E0425]: cannot find value `args` in this scope
   --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/math_basic.rs:539:56
    |
539 | gen_conversion_as_functions!(num_128_to_int => to_int (i128, u128) -> INT);
    |                                                        ^^^^ not found in this scope
    |
    = note: consider importing this function:
            std::env::args

error[E0425]: cannot find value `args` in this scope
   --> /private/tmp/nix-build-cargo-generate-0.12.0.drv-0/cargo-generate-0.12.0-vendor.tar.gz/rhai/src/packages/math_basic.rs:539:62
    |
539 | gen_conversion_as_functions!(num_128_to_int => to_int (i128, u128) -> INT);
    |                                                              ^^^^ not found in this scope
    |
    = note: consider importing this function:
            std::env::args
```
----

dotter:
```
error: builder for '/nix/store/2hys10lkn5vphyp3395zj7pi7c6r02s9-dotter-0.12.10.drv' failed with exit code 101;
       last 10 log lines:
       >    --> /private/tmp/nix-build-dotter-0.12.10.drv-0/dotter-0.12.10-vendor.tar.gz/rhai/src/packages/math_basic.rs:539:62
       >     |
       > 539 | gen_conversion_as_functions!(num_128_to_int => to_int (i128, u128) -> INT);
       >     |                                                              ^^^^ not found in this scope
       >     |
       >     = note: consider importing this function:
       >             std::env::args
       >
       > For more information about this error, try `rustc --explain E0425`.
       > error: could not compile `rhai` due to 47 previous errors
```
These errors all appear to be the same `rhai` ones as in `cargo-generate`.

----

dotenv-linter (works on master, but surely an error of this shape is not caused by a rustc upgrade):
```
error: builder for '/nix/store/5gc6nk01mzkdckp03mcg8c5x81gfyalj-dotenv-linter-3.2.0.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling update-informer v0.2.0
       >    Compiling dotenv-linter v3.2.0 (/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source)
       > error: linking with `/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
       >   |
       >   = note: "/nix/store/630b4hj9z3gj62c4fw3q7sxy1akql5l4-clang-wrapper-11.1.0/bin/cc" "-arch" "arm64" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source/target/aarch64-apple-darwin/release/deps/dotenv_linter-11c79816badd5ec2.dotenv_linter.21a199c0-cgu.
0.rcgu.o" "-L" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source/target/aarch64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source/target
/aarch64-apple-darwin/release/build/ring-09384eed980ec2c8/out" "-L" "/nix/store/3s9l3yn4zzhz1i9vs0j6zmbvlipal3yh-rustc-1.61.0/lib/rustlib/aarch64-apple-darwin/lib" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/rustckSCCmY/libring-432b2b54ba9542e2.rlib" "/nix/st
ore/3s9l3yn4zzhz1i9vs0j6zmbvlipal3yh-rustc-1.61.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-2c3a0cc128bcaaa8.rlib" "-framework" "Security" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/3s9l3yn4zzhz1i9vs0j6zmbvlipal3yh-rustc-
1.61.0/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/private/tmp/nix-build-dotenv-linter-3.2.0.drv-0/source/target/aarch64-apple-darwin/release/deps/dotenv_linter-11c79816badd5ec2" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `dotenv-linter` due to previous error
```
