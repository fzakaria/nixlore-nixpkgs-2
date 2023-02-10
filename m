From: "gilescope" <gilescope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rust
Date: Fri, 10 Feb 2023 11:42:16 +0000
Message-ID: <215677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215677
X-GitHub-Login: gilescope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rust is normally very well behaved and doesn't break but yesterday it broke and I really don't understand what it's missing:

`line 1580: header: command not found`

Any ideas what header is? or what recently changed.

### Steps To Reproduce

Steps to reproduce the behavior:
```
let
  mozillaOverlay =
    import (builtins.fetchGit {
	  url = "https://github.com/mozilla/nixpkgs-mozilla.git";
    });
  nixpkgs = import <nixpkgs> { overlays = [ mozillaOverlay ]; };
  rust-nightly = with nixpkgs; ((rustChannelOf { date = "2023-01-07"; channel = "nightly"; }).rust.override {
    extensions = [ "rust-src" ];
    targets = [ "wasm32-unknown-unknown" ];
  });
in
with nixpkgs; pkgs.mkShell {
  buildInputs = [
    zlib.dev
	clang
    pkg-config
	openssl.dev
    rust-nightly
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];

  RUST_SRC_PATH="${rust-nightly}/lib/rustlib/src/rust/src";
  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
  PROTOC = "${protobuf}/bin/protoc";
  ROCKSDB_LIB_DIR = "${rocksdb}/lib";
}
```
### Build log
```
install: copying file /nix/store/hkrl8r05k6nhf2wl3l7ckk7zzb5ay9bn-rust-src/lib/rustlib/src/rust/library/rustc-std-workspace-std/README.md
install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/libmemchr-410037e68e227fd9.rlib
install: copying file /nix/store/hkrl8r05k6nhf2wl3l7ckk7zzb5ay9bn-rust-src/lib/rustlib/src/rust/library/stdarch/examples/connect5.rs
install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/librustc_demangle-a4afa70dadd53b5c.rlib

    rust std installed.

/nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1580: header: command not found
error: builder for '/nix/store/d5ihd42wnljlmdd7kbhr6bnkl9ffxpv1-rust-std.drv' failed with exit code 127;
       last 10 log lines:
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/libcore-658cdd8d8c2a0952.rlib
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/libgimli-387e7e436b8d27dc.rlib
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/librustc_std_workspace_alloc-663a3b2cf8c65a8d.rlib
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/libminiz_oxide-a858bbb4a95cb685.rlib
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/libmemchr-410037e68e227fd9.rlib
       > install: copying file /nix/store/qp7pimg6svwv7la65gpap63c2i2g7yjf-rust-std/lib/rustlib/wasm32-unknown-unknown/lib/librustc_demangle-a4afa70dadd53b5c.rlib
       >
       >     rust std installed.
       >
       > /nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1580: header: command not found
       For full logs, run 'nix log /nix/store/d5ihd42wnljlmdd7kbhr6bnkl9ffxpv1-rust-std.drv'.
error: 1 dependencies of derivation '/nix/store/2v60i22bkkz98f875cifz5rb9vmqmdf7-rust-1.68.0-nightly-2023-01-06-0fb8b72ce.drv' failed to build
```
### Additional context

Probably an updated package or something broke it.

### Notify maintainers
@zowoq any ideas what's up?

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                            1.DONT PANIC
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.92, NixOS, 23.05 (Stoat), 23.05pre452326.fab09085df1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(gilescope): `"home-manager-21.05.tar.gz"`
 - channels(root): `"nixos, nixos-unstable, rust-overlay"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215677
