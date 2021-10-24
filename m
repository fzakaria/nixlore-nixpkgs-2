From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: find nested packages in git repositories
Date: Sun, 24 Oct 2021 18:31:24 +0000
Message-ID: <142699.c950372396@nixpkgs.nixlore.dev>
In-Reply-To: <142699@nixpkgs.nixlore.dev>
References: <142699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142699#issuecomment-950372396
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we have a test case for this?

got one now :slightly_smiling_face: 

here's the error message the test throws when b2aa19efe7ffacd5ba9642354ee51f2eb6a10d07 is reverted.

```log
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/git-dependency-rev-non-workspace-nested-crate//Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/s5hkav7whndbfz0szshpb46h4idqdq9a-gcc-wrapper-10.3.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --frozen --release
building '/nix/store/7zds35bsj1mbijcbprhzc5si3bv9n9rn-cargo-vendor-dir.drv'...
building '/nix/store/hgk9q95jlwcwcqmc0m7zn6jx7zr3krsi-cargo-vendor-dir.drv'...
building '/nix/store/s3rwmyv748p2p8dhf7wbzjlpx0ybg1ji-cargo-vendor-dir.drv'...
building '/nix/store/sw5f7rg4adsw3gkxqz89az13mxx6dimy-cargo-vendor-dir.drv'...
building '/nix/store/cl37yqbx67h7w5300g8nxz3alf8lyrzk-git-dependency-rev-0.1.0.drv'...
building '/nix/store/cdmbk2sq7f6fpfkyca3d4p2q81myyj59-git-dependency-0.1.0.drv'...
building '/nix/store/hhx5v9rgwqsqj90plhmjkd56ppsxpkal-git-dependency-branch-0.1.0.drv'...
error: no matching package named `cargo-test-support` found
location searched: https://github.com/rust-lang/cargo?branch=rust-1.53.0#4369396c
required by package `git-dependency-rev-non-workspace-nested-crate v0.1.0 (/build/git-dependency-rev-non-workspace-nested-crate)`
building '/nix/store/f7drs4qbv2nwvzy6kakqhxg01fl3ak9h-git-dependency-tag-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/x04kms2zjviz9dxrx05i5iaclilvvacg-git-dependency-rev
source root is git-dependency-rev
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/bxfsvbzif6vixsykm2ih4ls7d0m5p5vf-cargo-vendor-dir
builder for '/nix/store/nz2klkl3ffj41d94j0yi6xd3v0amf3ll-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv' failed with exit code 101
error: build of '/nix/store/cdmbk2sq7f6fpfkyca3d4p2q81myyj59-git-dependency-0.1.0.drv', '/nix/store/cl37yqbx67h7w5300g8nxz3alf8lyrzk-git-dependency-rev-0.1.0.drv', '/nix/store/f7drs4qbv2nwvzy6kakqhxg01fl3ak9h-git-dependency-tag-0.1.0.drv', '/nix/store/hhx5v9rgwqsqj90plhmjkd56ppsxpkal-git-dependency-branch-0.1.0.drv', '/nix/store/nz2klkl3ffj41d94j0yi6xd3v0amf3ll-git-dependency-rev-non-workspace-nested-crate-0.1.0.drv' failed
```
