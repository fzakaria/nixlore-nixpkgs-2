From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bootstrap-tools: Include libclang-cpp.11.1.dylib too
Date: Wed, 28 Apr 2021 17:05:13 +0000
Message-ID: <121055.patch.fa49e70c1b44@nixpkgs.nixlore.dev>
In-Reply-To: <121055@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055/commits/fa49e70c1b441657eb5d7c5d78777fa4db3764dd
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to include the library with the version suffix because
`libclang-cpp.dylib` is just a symlink.
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 7abce18ac1ba..7e72e4fa643d 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -99,7 +99,7 @@ in rec {
       cp -d ${llvmPackages.clang-unwrapped}/bin/clang* $out/bin
       cp -rd ${llvmPackages.clang-unwrapped.lib}/lib/* $out/lib
 
-      cp -d ${llvmPackages.libclang}/lib/libclang-cpp.dylib $out/lib
+      cp -d ${llvmPackages.libclang}/lib/libclang-cpp*.dylib $out/lib
       cp -d ${llvmPackages.libcxx}/lib/libc++*.dylib $out/lib
       cp -d ${llvmPackages.libcxxabi}/lib/libc++abi*.dylib $out/lib
       cp -d ${llvmPackages.compiler-rt}/lib/darwin/libclang_rt* $out/lib/darwin
