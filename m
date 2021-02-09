From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building rust lib with wasm-pack is not reproducible
Date: Tue, 09 Feb 2021 16:40:02 +0000
Message-ID: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to build my rust lib with `wasm-pack` inside a pure nix shell, I get the following error, which seems to be caused by wasm-pack trying to use my systems glibc (which is severly outdated) instead of the one installed inside the nix shell.

**To Reproduce**
Steps to reproduce the behavior:

1. Clone my repo
2. Enter the pure nix shell as defined by [shell.nix](https://github.com/iFreilicht/iris-rs/blob/main/shell.nix)
3. Try to compile using wasm-pack

In more detail:
```bash
$ git clone git@github.com:iFreilicht/iris-rs.git # or https://github.com/iFreilicht/iris-rs.git
$ cd iris-rs
$ nix-shell --pure
$ cd iris-hub
$ ldd --version
ldd (GNU libc) 2.32
# [...]
$ wasm-pack build
[INFO]: Checking for the Wasm target...
[INFO]: Compiling to Wasm...
warning: profiles for the non root package will be ignored, specify profiles at the workspace root:
package:   /home/[USERNAME]/repos/iris-rs/iris-hub/Cargo.toml
workspace: /home/[USERNAME]/repos/iris-rs/Cargo.toml
   Compiling proc-macro-error v1.0.4
   Compiling serde v1.0.121
   Compiling wasm-bindgen v0.2.69
   Compiling palette v0.5.0
error: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.32' not found (required by /home/[USERNAME]/repos/iris-rs/target/release/deps/libwasm_bindgen_macro-3a22ad8fd558cc68.so)
  --> /home/felix/.cargo/registry/src/github.com-1ecc6299db9ec823/wasm-bindgen-0.2.69/src/lib.rs:53:13
   |
53 |     pub use wasm_bindgen_macro::__wasm_bindgen_class_marker;
   |             ^^^^^^^^^^^^^^^^^^

error: aborting due to previous error

# [more errors like this, all with the same error message]

error: aborting due to previous error

error: build failed
Error: Compiling your crate to WebAssembly failed
Caused by: failed to execute `cargo build`: exited with exit code: 101
  full command: "cargo" "build" "--lib" "--release" "--target" "wasm32-unknown-unknown"
```
**Expected behavior**
I would expect wasm-pack to successfully build the library and not be dependent on the glibc version installed on my OS.

**Additional context**
This build also fails when I run it outside the machine, with the exact same errors. So

**Notify maintainers**

@dhl

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-123-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ga82vac): `"nixpkgs-21.03pre268853.d9c6f13e13f"`
 - nixpkgs: `/home/felix/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112535
