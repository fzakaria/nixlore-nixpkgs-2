From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustPackage: dont throw if cargoHash/cargoSha256 are not set
Date: Mon, 12 Sep 2022 12:17:31 +0000
Message-ID: <190925.patch.c37add40901f@nixpkgs.nixlore.dev>
In-Reply-To: <190925@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925/commits/c37add40901f1bce694ac315f3217159ba1848eb
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes an assert that checked if one of the FOD output hash
attributes were set, in the case cargoVendorDir/cargoLock were not.

If neither of those are used fetchCargoTarball is invoked to generate a
FOD, which now allows you to not pass it any hash so it can "prefetch"
the hash.

A warning will get printed explaining an empty hash is found, and
the fetcher will begin to do its magic. Afterwards the fetcher will
inevitably fail with a hash mismatch, and you can copy paste the
correct hash into either one of FOD output hash attributes.

This allows you to create an expression that will generate your
derivations hashes with less boilerplate, saving some typing.
---
 doc/languages-frameworks/rust.section.md        | 17 +++--------------
 .../rust/build-rust-package/default.nix         |  2 --
 2 files changed, 3 insertions(+), 16 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 0d4d5a1e83e1..0aab394605f5 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -55,20 +55,9 @@ used for [SRI](https://www.w3.org/TR/SRI/) hashes. For example:
 ```
 
 Both types of hashes are permitted when contributing to nixpkgs. The
-Cargo hash is obtained by inserting a fake checksum into the
-expression and building the package once. The correct checksum can
-then be taken from the failed build. A fake hash can be used for
-`cargoSha256` as follows:
-
-```nix
-  cargoSha256 = lib.fakeSha256;
-```
-
-For `cargoHash` you can use:
-
-```nix
-  cargoHash = lib.fakeHash;
-```
+Cargo hash is obtained by building the package once without
+`cargoSha256` or `cargoHash` set. The correct checksum can then be
+taken from the failed build.
 
 Per the instructions in the [Cargo Book](https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html)
 best practices guide, Rust applications should always commit the `Cargo.lock`
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 95b6f357e56a..1b1a64edb0f5 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -52,8 +52,6 @@
 , buildAndTestSubdir ? null
 , ... } @ args:
 
-assert cargoVendorDir == null && cargoLock == null -> !(args ? cargoSha256) && !(args ? cargoHash)
-  -> throw "cargoSha256, cargoHash, cargoVendorDir, or cargoLock must be set";
 assert buildType == "release" || buildType == "debug";
 
 let
