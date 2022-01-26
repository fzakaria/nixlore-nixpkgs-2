From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wasm-pack attempts to build or download and run executables.
Date: Wed, 26 Jan 2022 18:43:21 +0000
Message-ID: <156890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156890
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running wasm-pack attempts to do the following if the executables are not found on the path:

- Download binaryen (for wasm-opt).
- Build wasm-bindgen-cli.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Make an environment with the following packages available:
  - cacert
  - rustc
  - wasm-pack
2. Run `wasm-pack build --target=web --release`

### Expected behavior
All needed excutables should be included in wasm-pack's closure and be used locally.

### Screenshots
```
Error: failed to download from https://github.com/WebAssembly/binaryen/releases/download/version_90/binaryen-version_90-x86-linux.tar.gz
To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
```
<pre><font color="#26A269">**   Compiling**</font> wasm-bindgen-cli v0.2.78
<font color="#26A269">**    Finished**</font> release [optimized] target(s) in 1m 16s
<font color="#26A269">**  Installing**</font> /tmp/nix-build-ricochetrobots-wasm.drv-0/ricochetrobots/home/.cache/.wasm-pack/.wasm-bindgen-cargo-install-0.2.78/bin/wasm-bindgen
<font color="#26A269">**  Installing**</font> /tmp/nix-build-ricochetrobots-wasm.drv-0/ricochetrobots/home/.cache/.wasm-pack/.wasm-bindgen-cargo-install-0.2.78/bin/wasm-bindgen-test-runner
<font color="#26A269">**  Installing**</font> /tmp/nix-build-ricochetrobots-wasm.drv-0/ricochetrobots/home/.cache/.wasm-pack/.wasm-bindgen-cargo-install-0.2.78/bin/wasm2es6js
<font color="#26A269">**   Installed**</font> package `wasm-bindgen-cli v0.2.78` (executables `wasm-bindgen`, `wasm-bindgen-test-runner`, `wasm2es6js`)
</pre>

### Notify maintainers
@dhl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(kevincox): `""`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156890
