From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustPlatform.importCargoLock fails with git dependencies of the same package and version
Date: Thu, 28 Jul 2022 14:37:33 +0000
Message-ID: <183344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183344
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`rustPlatform.importCargoLock`, which is used by `rustPlatform.buildRustPackage` when `cargoLock.lockFile` is set, requires explicit hashes for all git dependencies in `outputHashes.<package>`, because their integrity can’t be verified otherwise. They are keyed by the package name and the version, which works fine for published crates, but can fail for git dependencies, where it is possible to have two packages with the same version but a different source URL (and therefore different contents and hashes).

### Steps To Reproduce

Try to import the cargo lock file for any rust project that depends on different git revisions of one package that share the same (Cargo.toml metadata) version.

I found this when trying to build the [firmware for Nitrokey 3](https://github.com/Nitrokey/nitrokey-3-firmware) with Nix, but I also created a minimal example to isolate this: https://github.com/sbruder/nix-cargo-two-unpinned-dependencies

In case of the latter, the build fails with the following message, even though there is a hash specified for `libc-0.2.126`:

    error: No hash was found while vendoring the git dependency libc-0.2.126. You can add
           a hash through the `outputHashes` argument of `importCargoLock`:

           outputHashes = {
             "libc-0.2.126" = "<hash>";
           };

           If you use `buildRustPackage`, you can add this attribute to the `cargoLock`
           attribute set.

### Expected behavior

One should be able to specify the output hash for each git version of the package that is used separately.

### Notify maintainers

@danieldk

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.05 (Quokka), 22.05.20220722.e3583ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/v039w5dpnfqy2qvqq04a489s8zqvr4di-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183344
