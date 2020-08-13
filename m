From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust: How to package Cargo extensions?
Date: Thu, 13 Aug 2020 12:22:41 +0000
Message-ID: <95332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95332
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo can be extended via custom commands: https://doc.rust-lang.org/book/ch14-05-extending-cargo.html

An example crate that requires this to build and install C-ABI compatibile dynamic and static libraries is [cargo-c](https://github.com/lu-zero/cargo-c).

It would be nice if a crate that requires `cargo-c` (e.g. `rav1e`) could just add it to `nativeBuildInputs` (which will add the required hooks).

IIRC we currently don't have suitable abstractions to easily achieve this(?). One problem is that `pkgs/build-support/rust/default.nix` uses:
```nix
  buildPhase = with builtins; args.buildPhase or ''
    ${stdenv.lib.optionalString (buildAndTestSubdir != null) "pushd ${buildAndTestSubdir}"}
    runHook preBuild

    (
    set -x
    env \
      "CC_${rust.toRustTarget stdenv.buildPlatform}"="${ccForBuild}" \
      "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
      "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
      "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
      cargo build \
        ${stdenv.lib.optionalString (buildType == "release") "--release"} \
        --target ${rustTarget} \
        --frozen ${concatStringsSep " " cargoBuildFlags}
    )

    [...]
```

But doesn't provide easy reuse of the `cargo build` arguments (e.g. via `passthru` or exported environment variables).

The `cargo-c`+`rav1e` example for better context: #91050

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95332
