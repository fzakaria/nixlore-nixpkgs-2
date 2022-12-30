From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crypthography cross build produces host's rust library
Date: Fri, 30 Dec 2022 19:04:13 +0000
Message-ID: <205807.c1368054541@nixpkgs.nixlore.dev>
In-Reply-To: <205807@nixpkgs.nixlore.dev>
References: <205807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205807#issuecomment-1368054541
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have gotten a little bit further...
```diff
diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index d5e4af33f60..560b8861fdc 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -2,8 +2,12 @@
 , stdenv
 , callPackage
 , buildPythonPackage
+, python
 , fetchPypi
 , rustPlatform
+, rust
+, rustc
+, cargo
 , setuptools-rust
 , openssl
 , Security
@@ -47,9 +51,11 @@ buildPythonPackage rec {
   nativeBuildInputs = lib.optionals (!isPyPy) [
     cffi
   ] ++ [
-    rustPlatform.cargoSetupHook
     setuptools-rust
-  ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ];
 
   buildInputs = [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
@@ -69,6 +75,9 @@ buildPythonPackage rec {
     pytz
   ];
 
+  CARGO_BUILD_TARGET = "${rust.toRustTargetSpec stdenv.hostPlatform}";
+  PYO3_CROSS_LIB_DIR = "${python}/lib/${python.libPrefix}";
+
   pytestFlagsArray = [
     "--disable-pytest-warnings"
   ];
```
But still, it fails to build when cross-compiling. For some reason, it can't find linker.
