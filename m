From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crypthography cross build produces host's rust library
Date: Mon, 12 Dec 2022 22:04:41 +0000
Message-ID: <205807.c1347404363@nixpkgs.nixlore.dev>
In-Reply-To: <205807@nixpkgs.nixlore.dev>
References: <205807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205807#issuecomment-1347404363
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI @Artturin didn't you work on python cross or am I mistaken your for someone else?

yeah i did but this is unrelated to python

```
python3.10-cryptography> error[E0463]: can't find crate for `core`
python3.10-cryptography>   |
python3.10-cryptography>   = note: the `aarch64-unknown-linux-gnu` target may not be installed
python3.10-cryptography>   = help: consider downloading the target with `rustup target add aarch64-unknown-linux-gnu`
python3.10-cryptography> error[E0463]: can't find crate for `compiler_builtins`
python3.10-cryptography> error[E0463]: can't find crate for `core`
python3.10-cryptography>    --> /build/cryptography-38.0.3-vendor.tar.gz/scopeguard/src/lib.rs:192:1
python3.10-cryptography>     |
python3.10-cryptography> 192 | extern crate core as std;
python3.10-cryptography>     | ^^^^^^^^^^^^^^^^^^^^^^^^^ can't find crate
python3.10-cryptography>     |
python3.10-cryptography>     = note: the `aarch64-unknown-linux-gnu` target may not be installed
python3.10-cryptography>     = help: consider downloading the target with `rustup target add aarch64-unknown-linux-gnu`
...
```

```diff
diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 0bbc30cd23c..828e20d7982 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -4,6 +4,7 @@
 , buildPythonPackage
 , fetchPypi
 , rustPlatform
+, rust
 , setuptools-rust
 , openssl
 , Security
@@ -49,7 +50,7 @@ buildPythonPackage rec {
   ] ++ [
     rustPlatform.cargoSetupHook
     setuptools-rust
-  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
+  ] ++ (with rustPlatform.rust; [ cargo rustc ]);
 
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
@@ -69,6 +70,11 @@ buildPythonPackage rec {
     pytz
   ];
 
+  CARGO_BUILD_TARGET = "${rust.toRustTargetSpec stdenv.hostPlatform}";
+
+  PKG_CONFIG_ALLOW_CROSS =
+    if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
+
   pytestFlagsArray = [
     "--disable-pytest-warnings"
   ];
```
