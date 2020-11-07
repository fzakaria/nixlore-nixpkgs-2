From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox fails to build, blocks 20.09 and unstable
Date: Sat, 07 Nov 2020 11:00:27 +0000
Message-ID: <103070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103070
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/129986842

**Additional context**
```
   Compiling gkrust v0.1.0 (/build/firefox-82.0.2/toolkit/library/rust)
     Running `CARGO=/nix/store/2ppmp5a34c8p1jyck57vq7ag72k2c19b-cargo-1.44.1/bin/.cargo-wrapped CARGO_MANIFEST_DIR=/build/firefox-82.0.2/toolkit/library/rust CARGO_PKG_AUTHORS='nobody@mozilla.org' CARGO_PKG_DESCRIPTION='Rust code for libxul' CARGO_PKG_HOMEPAGE= CARGO_PKG_NAME=gkrust CARGO_PKG_REPOSITORY= CARGO_PKG_VERSION=0.1.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=1 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE= LD_LIBRARY_PATH='/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/release/deps:/nix/store/dmqhaa7wh4r3x1vfzvcnrxc7sb422jk0-rustc-1.44.1/lib' /nix/store/dmqhaa7wh4r3x1vfzvcnrxc7sb422jk0-rustc-1.44.1/bin/rustc --crate-name gkrust toolkit/library/rust/lib.rs --error-format=json --json=diagnostic-rendered-ansi --crate-type staticlib --emit=dep-info,link -C opt-level=2 -C panic=abort -Clto --cfg 'feature="cubeb-remoting"' --cfg 'feature="cubeb_pulse_rust"' --cfg 'feature="gecko_profiler"' --cfg 'feature="gecko_profiler_parse_elf"' --cfg 'feature="moz_memory"' --cfg 'feature="moz_places"' --cfg 'feature="new_cert_storage"' --cfg 'feature="quantum_render"' --cfg 'feature="webgpu"' --cfg 'feature="webrtc"' --cfg 'feature="with_dbus"' -C metadata=13e7fecae53e3ed1 -C extra-filename=-13e7fecae53e3ed1 --out-dir /build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/build/firefox-82.0.2/build/cargo-linker -L dependency=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/release/deps --extern gkrust_shared=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libgkrust_shared-4e879b5c971ad03f.rlib --extern mozglue_static=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozglue_static-4afb20b8933f2e32.rlib --extern mozilla_central_workspace_hack=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozilla_central_workspace_hack-d36152670e96efd4.rlib --extern swgl=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libswgl-0c95870e9a3896a7.rlib -C opt-level=2 -C debuginfo=2 --cap-lints warn -C codegen-units=1 -L native=/nix/store/rxapwgz2hrj5y7d8wrqkhw6l7446f23c-dbus-1.12.20-lib/lib -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/lmdb-rkv-sys-a4c298427eebc317/out -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/mozglue-static-9d43252c4b8169a5/out -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/dist/bin -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/security/nss/lib/nss/nss_nss3 -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/security/nss/lib/ssl/ssl_ssl3 -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/config/external/nspr/pr -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/swgl-b996e405f0dade1a/out`
error: could not compile `gkrust`.

Caused by:
  process didn't exit successfully: `CARGO=/nix/store/2ppmp5a34c8p1jyck57vq7ag72k2c19b-cargo-1.44.1/bin/.cargo-wrapped CARGO_MANIFEST_DIR=/build/firefox-82.0.2/toolkit/library/rust CARGO_PKG_AUTHORS='nobody@mozilla.org' CARGO_PKG_DESCRIPTION='Rust code for libxul' CARGO_PKG_HOMEPAGE= CARGO_PKG_NAME=gkrust CARGO_PKG_REPOSITORY= CARGO_PKG_VERSION=0.1.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=1 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE= LD_LIBRARY_PATH='/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/release/deps:/nix/store/dmqhaa7wh4r3x1vfzvcnrxc7sb422jk0-rustc-1.44.1/lib' /nix/store/dmqhaa7wh4r3x1vfzvcnrxc7sb422jk0-rustc-1.44.1/bin/rustc --crate-name gkrust toolkit/library/rust/lib.rs --error-format=json --json=diagnostic-rendered-ansi --crate-type staticlib --emit=dep-info,link -C opt-level=2 -C panic=abort -Clto --cfg 'feature="cubeb-remoting"' --cfg 'feature="cubeb_pulse_rust"' --cfg 'feature="gecko_profiler"' --cfg 'feature="gecko_profiler_parse_elf"' --cfg 'feature="moz_memory"' --cfg 'feature="moz_places"' --cfg 'feature="new_cert_storage"' --cfg 'feature="quantum_render"' --cfg 'feature="webgpu"' --cfg 'feature="webrtc"' --cfg 'feature="with_dbus"' -C metadata=13e7fecae53e3ed1 -C extra-filename=-13e7fecae53e3ed1 --out-dir /build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/build/firefox-82.0.2/build/cargo-linker -L dependency=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/release/deps --extern gkrust_shared=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libgkrust_shared-4e879b5c971ad03f.rlib --extern mozglue_static=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozglue_static-4afb20b8933f2e32.rlib --extern mozilla_central_workspace_hack=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozilla_central_workspace_hack-d36152670e96efd4.rlib --extern swgl=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libswgl-0c95870e9a3896a7.rlib -C opt-level=2 -C debuginfo=2 --cap-lints warn -C codegen-units=1 -L native=/nix/store/rxapwgz2hrj5y7d8wrqkhw6l7446f23c-dbus-1.12.20-lib/lib -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/lmdb-rkv-sys-a4c298427eebc317/out -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/mozglue-static-9d43252c4b8169a5/out -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/dist/bin -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/security/nss/lib/nss/nss_nss3 -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/security/nss/lib/ssl/ssl_ssl3 -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/config/external/nspr/pr -L native=/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/swgl-b996e405f0dade1a/out` (signal: 9, SIGKILL: kill)
make[3]: *** [/build/firefox-82.0.2/config/makefiles/rust.mk:303: force-cargo-library-build] Error 101
make[3]: Leaving directory '/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu/toolkit/library/rust'
make[2]: *** [/build/firefox-82.0.2/config/recurse.mk:72: toolkit/library/rust/target] Error 2
make[2]: Leaving directory '/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-82.0.2/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-82.0.2/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-82.0.2/config/rules.mk:384: default] Error 2
builder for '/nix/store/8f54kvfzfncqb32p05dl5gdf103bwfq2-firefox-unwrapped-82.0.2.drv' failed with exit code 2
```

**Notify maintainers**
cc @andir

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103070
