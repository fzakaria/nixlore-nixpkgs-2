From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustPlatform.buildRustPackage: packages that support cross compilation fail to build on platforms that are cross compilation targets
Date: Sat, 13 Nov 2021 09:02:31 +0000
Message-ID: <145726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145726
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If a package supports cross compilation upstream:
https://github.com/bvaisvil/zenith/blob/8f890291284870ea12e065ada0844100ad7aa7dc/.cargo/config
https://github.com/EFForg/apkeep/blob/0.6.0/.cargo/config.toml

then if we build the package with `rustPlatform.buildRustPackage` on a platform that matches a target then cargo will attempt to use that configuration for building, leading to errors like:
```
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

   Compiling instant v0.1.10
error: could not compile `encoding_rs` due to previous error
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/pqx5zpfzj6a90li969dqpw9q51zh6q6c-apkeep-0.6.0.drv' failed with exit code 101
error: build of '/nix/store/pqx5zpfzj6a90li969dqpw9q51zh6q6c-apkeep-0.6.0.drv' failed
```
https://github.com/NixOS/nixpkgs/pull/145452/checks?check_run_id=4174333214

This is because we always pass `--target` to it, regardless of whether it's cross compiling or not: https://github.com/NixOS/nixpkgs/blob/6d3f429a203fac36639cf89d3cf85e5d74fe7d14/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L24

cargo assumes it is cross compiling when `--target` is passed: https://github.com/rust-lang/cargo/issues/5754#issuecomment-406806225

The easiest fix is to delete the cross compilation configuration like in https://github.com/NixOS/nixpkgs/pull/107237.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build apkeep on aarch64-linux.

### Expected behavior
Successful build.

### Additional context
https://github.com/NixOS/nixpkgs/pull/107237
https://github.com/NixOS/nixpkgs/pull/88616
https://github.com/NixOS/nixpkgs/pull/145452

### Notify maintainers
@retrry 

### Metadata
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixpkgs-21.11pre309670.253aecf69ed"`
 - channels(uribaghin): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145726
