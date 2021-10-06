From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_rocm.compiler-rt: replace dead patch with clone
Date: Wed, 06 Oct 2021 02:19:47 +0000
Message-ID: <140699.patch.45be479255d8@nixpkgs.nixlore.dev>
In-Reply-To: <140699@nixpkgs.nixlore.dev>
References: <140699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140699/commits/45be479255d805afa0dd7d8b0aefce6736c2e9ad
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix b/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
index 65a45fdae635..6ea4fb281f8f 100644
--- a/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
     (fetchpatch {
       name = "libsanitizer-no-cyclades-rocm.patch";
-      url = "https://reviews.llvm.org/file/data/nrhbpc5axblqwx2xyyzv/PHID-FILE-wwcpjvquusomoddmqcwo/file";
+      url = "https://gist.github.com/lovesegfault/b255dcf2fa4e202411a6a04b61e6cc04/raw";
       sha256 = "sha256-PMMSLr2zHuNDn1OWqumqHwB74ktJSHxhJWkqEKB7Z64=";
       stripLen = 1;
      })
