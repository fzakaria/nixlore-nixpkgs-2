From: "phenax" <phenax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fatal error: 'stdbool.h' file not found while building a rust application
Date: Sun, 23 May 2021 14:51:26 +0000
Message-ID: <124163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124163
X-GitHub-Login: phenax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I was using [gdnative](https://github.com/godot-rust/godot-rust) rust package which used to build fine with the following simplified derivation.
```
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs;
stdenv.mkDerivation {
  name = "test-derivation";
  buildInputs =  [ rustup llvmPackages.libclang clang ];
  shellHook = ''
    export LIBCLANG_PATH="${llvmPackages.libclang}/lib";
    export RUST_SRC_PATH="${rust.packages.stable.rustPlatform.rustLibSrc}";
  '';
}
```
Recently it stopped building after an update. It started giving me the following error -
```
   Compiling gdnative-sys v0.9.3
error: failed to run custom build command for `gdnative-sys v0.9.3`

Caused by:
  process didn't exit successfully: `/home/{user}/dev/godot/project/target/debug/build/gdnative-sys-50ddda9b96a492d3/build-script-build` (exit code: 101)
  --- stderr
  /home/{user}/.config/cargo/registry/src/github.com-1ecc6299db9ec823/gdnative-sys-0.9.3/godot_headers/gdnative/gdnative.h:62:10: fatal error: 'stdbool.h' file not found
  /home/{user}/.config/cargo/registry/src/github.com-1ecc6299db9ec823/gdnative-sys-0.9.3/godot_headers/gdnative/gdnative.h:62:10: fatal error: 'stdbool.h' file not found, err: true
  thread 'main' panicked at 'Unable to generate bindings: ()', /home/{user}/.config/cargo/registry/src/github.com-1ecc6299db9ec823/gdnative-sys-0.9.3/build.rs:218:43
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create a rust project for gdnative
2. Use the derivation mentioned above as `default.nix`
2. Run `nix-shell --run 'cargo build'`

**Expected behavior**
Expected it to build like it used to before the update.

**Metadata**
Output of `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre291103.d42cd445dde (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre291103.d42cd445dde, home-manager"`
 - channels({user}): `"home-manager, nixos-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124163
