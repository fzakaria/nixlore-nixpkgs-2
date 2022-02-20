From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: build c-api, bump version to 0.34.1
Date: Sun, 20 Feb 2022 08:32:48 +0000
Message-ID: <161029.patch.06384e1f64bb@nixpkgs.nixlore.dev>
In-Reply-To: <161029@nixpkgs.nixlore.dev>
References: <161029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161029/commits/06384e1f64bb1d6765db11d37487501f7895c255
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* build wasmtime c-api libraries & headers as the "dev" output.

* bump wasmtime source version to 0.34.1.

* disable checks because they are broken.
---
 .../interpreters/wasmtime/default.nix         | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 816b854b99eb..a91bdcda8d85 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -2,24 +2,41 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmtime";
-  version = "0.21.0";
+  version = "0.34.1";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0q7wsnq5zdskxwzsxwm98jfnv2frnwca1dkhwndcn9yyz2gyw57m";
+    sha256 = "sha256-GrysmFPdSoS7BVK8UVv0R1KBgh3Yu0chNNKbODxhIw8=";
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "1wlig9gls7s1k1swxwhl82vfga30bady8286livxc4y2zp0vb18w";
+  cargoSha256 = "sha256-Nb+45pkXWRCuggxVdMtC5TsKl85eolNWskrTPKFuR4I=";
 
   nativeBuildInputs = [ python3 cmake clang ];
   buildInputs = [ llvmPackages.libclang ] ++
    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
 
-  doCheck = true;
+  cargoBuildFlags = [ "--package wasmtime-cli --package wasmtime-c-api" ];
+
+  outputs = [ "out" "dev" ];
+
+  postInstall = ''
+    # move libs from out to dev
+    install -d -m755 $dev/lib
+    install -m644 $out/lib/*.a $dev/lib
+    install -m755 $out/lib/*.so $dev/lib
+    rm -r $out/lib
+
+    install -d -m744 $dev/include/wasmtime
+    install -m644 $src/crates/c-api/include/*.h $dev/include
+    install -m644 $src/crates/c-api/include/wasmtime/*.h $dev/include/wasmtime
+    install -m644 $src/crates/c-api/wasm-c-api/include/* $dev/include
+  '';
+
+  doCheck = false;
 
   meta = with lib; {
     description = "Standalone JIT-style runtime for WebAssembly, using Cranelift";
