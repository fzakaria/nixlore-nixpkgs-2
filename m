From: "Redvers Davies" <red@infect.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ponyc: update 0.37.0
Date: Wed, 23 Sep 2020 14:33:17 +0000
Message-ID: <98568.patch.d3c020928b3e@nixpkgs.nixlore.dev>
In-Reply-To: <98568@nixpkgs.nixlore.dev>
References: <98568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98568/commits/d3c020928b3e097d6635bf5098ae0c06af7e9028
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ponyc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index 2476246d40c6..0310f60fd147 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -18,12 +18,12 @@ clangStdenv.mkDerivation ( rec {
 # as possible so hopefully in a few revisions this package build will
 # become a lot simpler.
 #
-# https://reviews.llvm.org/rG9f4f237e29e7150dfcf04ae78fa287d2dc8d48e2 
+# https://reviews.llvm.org/rG9f4f237e29e7150dfcf04ae78fa287d2dc8d48e2
 
     fetchSubmodules = true;
   };
 
-# build time dependencies for the patched LLVM also need patches 
+# build time dependencies for the patched LLVM also need patches
   googletest = fetchurl {
     url = https://github.com/google/googletest/archive/release-1.8.1.tar.gz;
     sha256 = "17147961i01fl099ygxjx4asvjanwdd446nwbq9v8156h98zxwcv";
@@ -53,8 +53,8 @@ clangStdenv.mkDerivation ( rec {
   postPatch = ''
     # Patching Vendor LLVM
     patchShebangs --host build/build_libs/gbenchmark-prefix/src/benchmark/tools/*.py
-    patch -d lib/llvm/src/ -p1 < lib/llvm/patches/2020-01-07-01-c-exports.diff 
-    patch -d lib/llvm/src/ -p1 < lib/llvm/patches/2019-12-23-01-jit-eh-frames.diff 
+    patch -d lib/llvm/src/ -p1 < lib/llvm/patches/2020-01-07-01-c-exports.diff
+    patch -d lib/llvm/src/ -p1 < lib/llvm/patches/2019-12-23-01-jit-eh-frames.diff
 
     # Patching CMakeList to remove all the download code which will fail inside
     # the sandbox.
