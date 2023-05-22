From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: fix decrypting credentials after update
Date: Mon, 22 May 2023 07:27:03 +0000
Message-ID: <233369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233369
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

VSCode proprietary uses a security-by-obscurity module which derives encryption keys for credentials as follows (see `/lib/vscode/resources/app/node_modules/vscode-encrypt/rs-pure/src/lib.rs`, which is not on github for some reason?):

(also, before anyone says I'm exposing Microsoft proprietary code, it's in the tarball and there's a LICENSE file that says MIT)
```rust
fn create_key(key: &[u8]) -> Result<Vec<u8>, Error> {
    use openssl::hash::{Hasher, MessageDigest};

    let exe = std::env::current_exe().map_err(|_| Error::generic())?;
    let exe = exe.to_string_lossy();
    let mut exe = exe.as_ref();

    // SNAP is set to the directory where the snap is mounted when running in a snap package. This snap path has a version number in it
    // which can't be used to reliably encrypt/decrypt after a version update. to get around this, we check for the SNAP environment
    // variable and remove that from the process path. What’s left over is /usr/bin/code (or similar) which is perfect to be used in the encryption.
    // More info: https://snapcraft.io/docs/environment-variables
    if cfg!(target_os = "linux") {
        if let Ok(snap) = std::env::var("SNAP") {
            if exe.contains(&snap) {
                exe = &exe[snap.len()..];
            }
        }
    }

    let mut h = Hasher::new(MessageDigest::sha256()).unwrap();
    h.update(key).unwrap();
    h.update(exe.as_bytes()).unwrap();
    Ok(h.finish().unwrap().to_vec())
}
```
Which invalidates the stored credentials if the store path ever changes.

Work around this by removing the encryption module entirely, which forces a fallback to plaintext storage: https://github.com/microsoft/vscode/blob/4700994c75c9c44c762e48d626042e3f2633c98d/src/vs/platform/encryption/node/encryptionMainService.ts#L24

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233369
base-commit: 9c6ea01e02a3c2d40368d58313f8cd73241bf4f5
