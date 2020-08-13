From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: railcar: builds fail on macOS
Date: Thu, 13 Aug 2020 16:03:50 +0000
Message-ID: <95346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95346
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious about railcar and noted that it's marked as `platforms.all` so I decided to give it a try.

- The first attempt failed at an error over a missing `endian.h` in libseccomp:
    ```
        Making all in .
      CC       libseccomp_la-api.lo
    api.c:22:10: fatal error: 'endian.h' file not found
    #include <endian.h>
             ^~~~~~~~~~
    1 error generated.
    make[3]: *** [Makefile:889: libseccomp_la-api.lo] Error 1
    make[2]: *** [Makefile:1646: all-recursive] Error 1
    make[1]: *** [Makefile:513: all-recursive] Error 1
    make: *** [Makefile:422: all] Error 2
    builder for '/nix/store/hywz6vm0xi9v5zz5vb81k7w8b8pan8m7-libseccomp-2.4.3.drv' failed with exit code 2
    ```
- I gather this is Linux-only and could find at least one other PR that fixed a macOS build of a different project by just removing it as a buildInput ([it is the only buildInput](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/virtualization/railcar/default.nix#L18)) and the cargo build fell over on some issues with caps:
    ```
    ++ env CC_x86_64-apple-darwin=/nix/store/zbdbaflg163wvk8cjn69r4668zgq1yb7-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/zbdbaflg163wvk8cjn69r4668zgq1yb7-clang-wrapper-7.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/zbdbaflg163wvk8cjn69r4668zgq1yb7-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/zbdbaflg163wvk8cjn69r4668zgq1yb7-clang-wrapper-7.1.0/bin/c++ cargo build --release --target x86_64-apple-darwin --frozen
       Compiling libc v0.2.45
       Compiling cfg-if v0.1.6
       Compiling unicode-xid v0.0.4
       Compiling num-traits v0.2.6
       Compiling rustc-demangle v0.1.9
       Compiling quote v0.3.15
       Compiling void v1.0.2
       Compiling bitflags v1.0.4
       Compiling nix v0.12.0
       Compiling itoa v0.3.4
       Compiling dtoa v0.4.3
       Compiling unicode-width v0.1.5
       Compiling serde v0.9.15
       Compiling ansi_term v0.11.0
       Compiling vec_map v0.8.1
       Compiling strsim v0.7.0
       Compiling railcar v1.0.4 (/private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/source)
       Compiling enum_derive v0.1.7
       Compiling bitflags v0.7.0
       Compiling custom_derive v0.1.7
       Compiling scopeguard v0.3.3
       Compiling lazy_static v0.2.11
       Compiling log v0.4.6
       Compiling synom v0.11.3
       Compiling textwrap v0.10.0
       Compiling syn v0.11.11
       Compiling log v0.3.9
       Compiling backtrace v0.3.9
       Compiling atty v0.2.11
       Compiling nix v0.8.1
       Compiling seccomp-sys v0.1.2
       Compiling clap v2.32.0
       Compiling error-chain v0.8.1
       Compiling error-chain v0.10.0
       Compiling caps v0.0.1
       Compiling serde_codegen_internals v0.14.2
    error[E0425]: cannot find function `prctl` in crate `libc`
     --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/ambient.rs:8:30
      |
    8 |     let ret = unsafe { libc::prctl(nr::PR_CAP_AMBIENT, nr::PR_CAP_AMBIENT_CLEAR_ALL, 0, 0, 0) };
      |                              ^^^^^ not found in `libc`

    error[E0425]: cannot find function `prctl` in crate `libc`
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/ambient.rs:17:15
       |
    17 |         libc::prctl(nr::PR_CAP_AMBIENT,
       |               ^^^^^ not found in `libc`

    error[E0425]: cannot find function `prctl` in crate `libc`
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/ambient.rs:31:15
       |
    31 |         libc::prctl(nr::PR_CAP_AMBIENT,
       |               ^^^^^ not found in `libc`

    error[E0425]: cannot find function `prctl` in crate `libc`
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/ambient.rs:46:15
       |
    46 |         libc::prctl(nr::PR_CAP_AMBIENT,
       |               ^^^^^ not found in `libc`

    error[E0425]: cannot find function `prctl` in crate `libc`
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/bounding.rs:17:30
       |
    17 |     let ret = unsafe { libc::prctl(nr::PR_CAPBSET_DROP, cap.index() as libc::c_uint, 0, 0) };
       |                              ^^^^^ not found in `libc`

    error[E0425]: cannot find function `prctl` in crate `libc`
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/bounding.rs:25:30
       |
    25 |     let ret = unsafe { libc::prctl(nr::PR_CAPBSET_READ, cap.index() as libc::c_uint, 0, 0) };
       |                              ^^^^^ not found in `libc`

    error[E0308]: mismatched types
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/base.rs:10:36
       |
    10 |     let r = unsafe { libc::syscall(nr::CAPGET, hdr, data) };
       |                                    ^^^^^^^^^^ expected `i32`, found `i64`
       |
    help: you can convert an `i64` to `i32` and panic if the converted value wouldn't fit
       |
    10 |     let r = unsafe { libc::syscall(nr::CAPGET.try_into().unwrap(), hdr, data) };
       |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    error[E0308]: mismatched types
      --> /private/var/folders/hg/pt5wsk1n54d1prjyg9pff5_r0000gn/T/nix-build-railcar-1.0.4.drv-0/railcar-1.0.4-vendor.tar.gz/caps/src/base.rs:18:36
       |
    18 |     let r = unsafe { libc::syscall(nr::CAPSET, hdr, data) };
       |                                    ^^^^^^^^^^ expected `i32`, found `i64`
       |
    help: you can convert an `i64` to `i32` and panic if the converted value wouldn't fit
       |
    18 |     let r = unsafe { libc::syscall(nr::CAPSET.try_into().unwrap(), hdr, data) };
       |                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

    error: aborting due to 8 previous errors

    Some errors have detailed explanations: E0308, E0425.
    For more information about an error, try `rustc --explain E0308`.
    error: could not compile `caps`.

    To learn more, run the command again with --verbose.
    warning: build failed, waiting for other jobs to finish...
    error: build failed
    builder for '/nix/store/plr1w47wkx3xjz096dm13i1pyl9529z9-railcar-1.0.4.drv' failed with exit code 101
    ```
Other notes:
- I looked to see if Hydra was building this for darwin and don't see any builds. I guess hydra is smart enough not to bother with darwin given the libseccomp input. I noticed that ofborg didn't bother with building darwin on the original PR, either.
- Also, I noticed that oracle has archived the railcar repo. I only see [one fork with more than one star](https://github.com/drahnr/railcar) at the moment. They've done some work on the CI earlier this year, at least, which seems to be a good signal?

**Notify maintainers**
@spacekookie @alyssais

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(abathur): `"darwin, nixpkgs-20.09pre235189.d7e20ee25ed"`
 - nixpkgs: `/Users/abathur/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95346
