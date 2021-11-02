From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_*.clang-unwrapped: make scan-build-py work
Date: Tue, 02 Nov 2021 23:16:01 +0000
Message-ID: <144302.patch.c6fcc4c1fba4@nixpkgs.nixlore.dev>
In-Reply-To: <144302@nixpkgs.nixlore.dev>
References: <144302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144302/commits/c6fcc4c1fba4b676fb71290a056a09c0ad9c7684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move scan-build-py and its dependencies libear, libscanbuild,
analyze{c++,cc} and intercept-{cc,c++} where they are patchShebanged
without incurring an extra dependency on python for $out.

libear, libscanbuild, libexec/{intercept,analyze}-c* are tracked in
clang/tools/scan-build-py, so I assume they aren't used by anything
else.
---
 .../compilers/llvm/common/clang/default.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 7afa284c25a2..eb89ec6880d7 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -113,7 +113,15 @@ let
       mv $out/share/scan-view/*.py $python/share/scan-view
     '') + ''
       rm $out/bin/c-index-test
-      patchShebangs $python/bin
+
+      # Move scan-build-py (!) and its dependencies to $python
+      moveToOutput "bin/scan-build-py" "$python"
+      moveToOutput "lib/libear" "$python"
+      moveToOutput "lib/libscanbuild" "$python"
+      moveToOutput "libexec/analyze-c*" "$python"
+      moveToOutput "libexec/intercept-c*" "$python"
+
+      patchShebangs $python/bin $python/libexec
 
       mkdir -p $dev/bin
     '' + (if lib.versionOlder release_version "15" then ''
