From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Thu, 15 Dec 2022 12:59:00 +0000
Message-ID: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Rust toolchains installed from nixpkg `rustup` tool can't build hello world crate on `aarch64-darwin` due to a linker error against `libiconv`.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Spin up a `aarch64-darwin` machine
2. `nix build nixpkgs#rustup`
3. `result/bin/cargo new helloworld`
4. `cd helloworld`
5. `../result/bin/cargo build `

### Expected behavior

I expect the rustup cargo to be able to compile things.

### Error message from cargo

```
   Compiling testblah v0.1.0 (/Users/ath/Desktop/testblah)
error: linking with `cc` failed: exit status: 1
  |
  = note: "cc" "-arch" "arm64" "/var/folders/jv/jm_5dpd13k1czv1qhs_v89h00000gn/T/rustcG7f5px/symbols.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.14zk7xfwqfsi8obc.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.2i6y6y31mosa6scy.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.2tio27vfxt1a8lu5.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.4exdptxntusv1fad.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.58xrho40r656pdxz.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.eg5oyg41tbtyj2m.rcgu.o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca.2nytofdm5s8bcmvm.rcgu.o" "-L" "/Users/ath/Desktop/testblah/target/debug/deps" "-L" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libstd-e24e0c7fd09714c0.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-b21ee2fb93f4a334.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libobject-4ce05f7a889fff94.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-066d562bc324b771.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-8cb0c59b12697637.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libgimli-07d89e6b9536e071.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-c65b90a0ba43b683.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-9f8f7348c047b33a.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-34c451524b66e414.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-b1a98f39eda4ff6a.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libadler-1c7622591b95f47e.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-5ee0c1cf171b84b0.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libunwind-3ee364d970255739.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-85b53c7fb22d1018.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/liblibc-b5372de70a998108.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/liballoc-945b7af0c9f21aac.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-0251f0b5857602a2.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libcore-9382e8c089006a25.rlib" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-6b5d600bff28faab.rlib" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/Users/ath/.rustup/toolchains/stable-aarch64-apple-darwin/lib/rustlib/aarch64-apple-darwin/lib" "-o" "/Users/ath/Desktop/testblah/target/debug/deps/testblah-0add0e46f6f9b1ca" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: ld: library not found for -liconv
          collect2: error: ld returned 1 exit status
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `0`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
```

This is a flake-based deployment without any channels configured and `nix-info` bails out after that.

CC @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206242
