From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Tue, 23 Feb 2021 18:24:46 +0000
Message-ID: <114152.c784413542@nixpkgs.nixlore.dev>
In-Reply-To: <114152@nixpkgs.nixlore.dev>
References: <114152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152#issuecomment-784413542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox currently fails to complete its build:

```
Compiling gkrust v0.1.0 (/build/firefox-86.0/toolkit/library/rust)
[...]
   Compiling gkrust v0.1.0 (/build/firefox-86.0/toolkit/library/rust)
     Running `CARGO=/nix/store/9p0yf4yzsc8by6xviags56c3mb3fxkkw-cargo-1.49.0/bin/.cargo-wrapped CARGO_CRATE_NAME=gkrust CARGO_MANIFEST_DIR=/build/firefox-86.0/toolkit/library/rust CARGO_PKG_AUTHORS='nobody@mozilla.org' CARGO_PKG_DESCRIPTION='Rust code for libxul' CARGO_PKG_HOMEPAGE='' CARGO_PKG_LICENSE=MPL-2.0 CARGO_PKG_LICENSE_FILE='' CARGO_PKG_NAME=gkrust CARGO_PKG_REPOSITORY='' CARGO_PKG_VERSION=0.1.0 CARGO_PKG_VERSION_MAJOR=0 CARGO_PKG_VERSION_MINOR=1 CARGO_PKG_VERSION_PATCH=0 CARGO_PKG_VERSION_PRE='' CARGO_PRIMARY_PACKAGE=1 LD_LIBRARY_PATH='/build/firefox-86.0/obj-x86_64-pc-linux-gnu/release/deps:/nix/store/hjfx3ks24bx9wh5fl8njix5bil483wv1-rustc-1.49.0/lib' /nix/store/hjfx3ks24bx9wh5fl8njix5bil483wv1-rustc-1.49.0/bin/rustc --crate-name gkrust toolkit/library/rust/lib.rs --error-format=json --json=diagnostic-rendered-ansi --crate-type staticlib --emit=dep-info,link -C opt-level=2 -C panic=abort -C embed-bitcode=no -Clto --cfg 'feature="cubeb-remoting"' --cfg 'feature="cubeb_pulse_rust"' --cfg 'feature="gecko_profiler"' --cfg 'feature="gecko_profiler_parse_elf"' --cfg 'feature="glean"' --cfg 'feature="glean_with_gecko"' --cfg 'feature="moz_memory"' --cfg 'feature="moz_places"' --cfg 'feature="quantum_render"' --cfg 'feature="remote_agent"' --cfg 'feature="webgpu"' --cfg 'feature="webrtc"' --cfg 'feature="with_dbus"' -C metadata=8110427686c9a2b1 -C extra-filename=-8110427686c9a2b1 --out-dir /build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/build/firefox-86.0/build/cargo-linker -L dependency=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/release/deps --extern gkrust_shared=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libgkrust_shared-e6e8e2568b0ea26a.rlib --extern mozglue_static=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozglue_static-05605d17e21c2583.rlib --extern mozilla_central_workspace_hack=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libmozilla_central_workspace_hack-8f62346e0eb73c49.rlib --extern swgl=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/deps/libswgl-2487e4a3786a06c9.rlib -C opt-level=2 -C debuginfo=2 --cap-lints warn -Cembed-bitcode=yes -C codegen-units=1 -L native=/nix/store/ha3r52724cqfyqv99mlgiy0kh5qrl2x0-dbus-1.12.20-lib/lib -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/lmdb-rkv-sys-d019add3c49f8031/out -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/mozglue-static-87c85b5e062fadfb/out -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/dist/bin -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/security/nss/lib/nss/nss_nss3 -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/security/nss/lib/ssl/ssl_ssl3 -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/config/external/nspr/pr -L native=/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/build/swgl-10148541e9714fa1/out`
    Finished release [optimized] target(s) in 31m 53s
/build/firefox-86.0/obj-x86_64-pc-linux-gnu/_virtualenvs/init_py3/bin/python -m mozbuild.action.check_binary --target --networking /build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/libgkrust.a
BUILDTASK {"argv": ["/build/firefox-86.0/python/mozbuild/mozbuild/action/check_binary.py", "--target", "--networking", "/build/firefox-86.0/obj-x86_64-pc-linux-gnu/x86_64-unknown-linux-gnu/release/libgkrust.a"], "start": 1614104484.0319555, "end": 1614104486.467667, "context": null}
make[3]: Leaving directory '/build/firefox-86.0/obj-x86_64-pc-linux-gnu/toolkit/library/rust'
make[2]: Leaving directory '/build/firefox-86.0/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-86.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-86.0/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-86.0/config/rules.mk:355: default] Error 2
builder for '/nix/store/awb9fwa24ky3ykzi11812jcjv18r202m-firefox-unwrapped-86.0.drv' failed with exit code 2
```
