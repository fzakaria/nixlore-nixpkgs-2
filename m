From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasilibc.tests: check compilations of trivial C(++) binaries
Date: Wed, 05 Jul 2023 18:36:13 +0000
Message-ID: <241739.patch.f2617d293c5a@nixpkgs.nixlore.dev>
In-Reply-To: <241739@nixpkgs.nixlore.dev>
References: <241739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241739/commits/f2617d293c5a66738fd4195c909532381e039fec
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a quicker way than building firefox to see if linking works.
---
 .../libraries/wasilibc/default.nix            | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index cf4bd36e4a2c..6eecbd9b671e 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -7,6 +7,8 @@
 # For tests
 , firefox-unwrapped
 , firefox-esr-unwrapped
+, pkgsCross
+, wasmtime
 }:
 
 let
@@ -58,6 +60,41 @@ stdenv.mkDerivation {
   passthru = {
     tests = {
       inherit firefox-unwrapped firefox-esr-unwrapped;
+      simple-c-cxx-binaries = pkgsCross.wasi32.runCommandCC "simple-c-cxx-binaries" {
+        nativeBuildInputs = [
+          wasmtime
+        ];
+      } ''
+        cat > test.c <<EOF
+        #include <stdio.h>
+        int main(void) {
+          puts("Hello from C");
+          return 0;
+        }
+        EOF
+        cat > test.cpp <<EOF
+        #include <iostream>
+        int main(void) {
+          std::cout<<"Hello from C++\n";
+          return 0;
+        }
+        EOF
+
+        mkdir -p "$out/bin"
+        # TODO(@sternenseemann): compile with -pthread if enableThreads
+        $CC -o "$out/bin/test-c" test.c
+        $CXX -o "$out/bin/test-cxx" test.cpp -lc++ -lc++abi
+
+        export HOME=$TMPDIR
+        export WASMTIME_FLAGS=(${
+          lib.escapeShellArgs (lib.optionals enableThreads [
+            "--wasm-features=threads"
+            "--wasi-modules=experimental-wasi-threads"
+          ])
+        })
+        wasmtime run "''${WASMTIME_FLAGS[@]}" "$out/bin/test-c"
+        wasmtime run "''${WASMTIME_FLAGS[@]}" "$out/bin/test-cxx"
+      '';
     };
     hasThreads = enableThreads;
   };
