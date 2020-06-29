From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildrustPackage doesn't have pkgconfig in path anymore and fails to build crates with native dependencies
Date: Mon, 29 Jun 2020 16:10:55 +0000
Message-ID: <91775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91775
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
if you add `pkg-config` to `buildInputs`, it's not available in the build environment of `buildRustPackage`
which causes rust packages with native dependencies fail to build

**To Reproduce**
```
self: super: {
  cryptobox = self.callPackage (
    { fetchFromGitHub, rustPlatform, pkgconfig, libsodium }:
      rustPlatform.buildRustPackage rec {
        name = "cryptobox-c-${version}";
        version = "2019-06-17";
        buildInputs = [ pkgconfig libsodium ];
        src = fetchFromGitHub {
          owner = "wireapp";
          repo = "cryptobox-c";
          rev = "4067ad96b125942545dbdec8c1a89f1e1b65d013";
          sha256 = "1i9dlhw0xk1viglyhail9fb36v1awrypps8jmhrkz8k1bhx98ci3";
        };
        cargoSha256 = "0m85c49hvvxxv7jdipfcaydy4n8iw4h6myzv63v7qc0fxnp1vfm8";
        postInstall = ''
          mkdir -p $out/include
          cp src/cbox.h $out/include
        '';
      }
  ) {};
}
```
```
$ nix-build -A cryptobox
   Compiling pkg-config v0.3.9
   Compiling libc v0.2.35
   Compiling byteorder v1.2.1
   Compiling cbor-codec v0.7.1
   Compiling libsodium-sys v0.0.16
error: failed to run custom build command for `libsodium-sys v0.0.16`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libsodium-sys-1407b2b2fa1d9557/build-script-build` (exit code: 101)
--- stdout
cargo:rerun-if-env-changed=SODIUM_LIB_DIR
cargo:rerun-if-env-changed=SODIUM_STATIC

--- stderr
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: "Failed to run `\"pkg-config\" \"--libs\" \"--cflags\" \"libsodium\"`: No such file or directory (os error 2)"', /build/cryptobox-c-2019-06-17-vendor.tar.gz/libsodium-sys/build.rs:20:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
**Expected behavior**
```
$ nix-shell --pure ./default.nix
```
should have `pkg-config` in PATH but it does not

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

The builds works on 20.03, but fails on `nixpkgs-unstable` so it's a recent breakage

**Notify maintainers**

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
GitHub: https://github.com/NixOS/nixpkgs/issues/91775
