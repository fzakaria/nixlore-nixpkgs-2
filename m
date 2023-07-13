From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.70.0 -> 1.71.0
Date: Thu, 13 Jul 2023 16:38:05 +0000
Message-ID: <243283.c1634556060@nixpkgs.nixlore.dev>
In-Reply-To: <243283@nixpkgs.nixlore.dev>
References: <243283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243283#issuecomment-1634556060
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrap segfault doesn't occur on my aarch64-darwin machine, but I did find the following changes necessary:

1. `curl` needs to be added to `nativeBuildInputs`

The rustc build depends on `curl-sys` crate, and right now it builds a vendored version of curl (v8.0.1), which runs into the following error:
```
The following warnings were emitted during compilation:

warning: curl/lib/hostip.c:70:10: fatal error: 'SystemConfiguration/SCDynamicStoreCopySpecific.h' file not found
warning: #include <SystemConfiguration/SCDynamicStoreCopySpecific.h>
warning:          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: 1 error generated.

error: failed to run custom build command for `curl-sys v0.4.61+curl-8.0.1`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-rustc-1.71.0.drv-0/rustc-1.71.0-src/build/aarch64-apple-darwin/stage2-tools/release/build/curl-sys-c02eeca0a2510259/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=curl
  failed to run curl-config (No such file or directory (os error 2)), building from source
  cargo:rerun-if-env-changed=LIBCURL_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64_apple_darwin
  cargo:rerun-if-env-changed=LIBCURL_STATIC
  cargo:rerun-if-env-changed=LIBCURL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  Couldn't find libcurl from pkgconfig (`PKG_CONFIG_ALLOW_SYSTEM_CFLAGS="1" PKG_CONFIG_ALLOW_SYSTEM_LIBS="1" PKG_CONFIG_PATH="/nix/store/ixgsjl8574wv65ckp67m96cvbv601cpz-file-5.44-dev/lib/pkgconfig:/nix/store/2rrfpkq6cr8ppip9szl0z1qfdlskdinq-python3-3.10.12/lib/pkgconfig:/nix/store/q0j67794rdysbnskp2nh2hvl60dli5fc-libffi-3.4.4-dev/lib/pkgconfig:/nix/store/9zw7p4b28ry1xp1s13g7vqw8w245jmqp-xz-5.4.3-dev/lib/pkgconfig:/nix/store/m03ps74fh179s045as6m330irx4axldb-openssl-3.0.9-dev/lib/pkgconfig:/nix/store/m1yvlxivrf20x59pnp3f7ql3av1jzvrg-ncurses-6.4-dev/lib/pkgconfig:/nix/store/7pp4n0nyjxwg5hirikr1wz064p4rjv0d-zlib-1.2.13-dev/lib/pkgconfig" "pkg-config" "--libs" "--cflags" "libcurl"` did not exit successfully: exit status: 1
  error: could not find system library 'libcurl' required by the 'curl-sys' crate
```
I think that nixpkg's curl doesn't have this issue because the dependency on `SystemConfiguration` is patched out in `curl/7.79.1-darwin-no-systemconfiguration.patch`. However, I am not sure why this wasn't an issue before.

I also notice this outdated part of `postPatch` that isn't doing anything anymore and ought to be removed:
```
# Fix the configure script to not require curl as we won't use it
sed -i configure \
  -e '/probe_need CFG_CURL curl/d'
```
2. `CoreServices` needs to be added to `buildInputs` on Darwin, or else:
```
  = note: ld: framework not found CoreServices
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)


The following warnings were emitted during compilation:

warning: Could not find `.git/HEAD` from manifest dir!

error: could not compile `rust-analyzer` (bin "rust-analyzer") due to previous error
Build completed unsuccessfully in 0:09:39
make: *** [Makefile:12: all] Error 1
```
