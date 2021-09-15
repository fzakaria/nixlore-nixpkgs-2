From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghc: Configure LLC and OPT explicitly
Date: Wed, 15 Sep 2021 22:39:52 +0000
Message-ID: <138070.patch.45f4836ea021@nixpkgs.nixlore.dev>
In-Reply-To: <138070@nixpkgs.nixlore.dev>
References: <138070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138070/commits/45f4836ea02114b5891fa4f9bc611e18fbf2a9d9
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set LLC and OPT explicitly to the absolute paths to the respective LLVM
utilities, ensuring that these needn't be in PATH for the compiler to
find them.
---
 pkgs/development/compilers/ghc/8.10.7.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index 75ed2df2b5f4..e7ee1f272f88 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -186,6 +186,9 @@ stdenv.mkDerivation (rec {
 
     echo -n "${buildMK}" > mk/build.mk
     sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
+  '' + lib.optionalString useLLVM ''
+    export LLC="${llvmPackages.llvm}/bin/llc"
+    export OPT="${llvmPackages.llvm}/bin/opt"
   '' + lib.optionalString (!stdenv.isDarwin) ''
     export NIX_LDFLAGS+=" -rpath $out/lib/ghc-${version}"
   '' + lib.optionalString stdenv.isDarwin ''
