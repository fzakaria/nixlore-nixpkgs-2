From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_*.clang-unwrapped: make scan-build work if perl in PATH
Date: Tue, 02 Nov 2021 23:16:02 +0000
Message-ID: <144302.patch.8792e3067aee@nixpkgs.nixlore.dev>
In-Reply-To: <144302@nixpkgs.nixlore.dev>
References: <144302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144302/commits/8792e3067aee949b7febafbae31cb821e64b097c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a conservative take on making scan-build work. It basically
needs two things

- perl, idelly via a patched shebang
- Access to {ccc,c++}-analyzer which is provided easily by moving
  libexec. Patching scan-build to look into $lib would defeat the
  purpose of the separate outputs, of course.

The former is not provided via this change, instead /usr/bin/env and
perl in PATH are required. This is mainly to avoid the closure size
increase of ~100MB caused by perl plus potential bootstrapping trouble
on darwin. (scan-build-py can be made to work without much less problems
since clang-unwrapped.python already depends on python.) We can probably
improve on this by adding scan-build* to clang-tools.
---
 pkgs/development/compilers/llvm/common/clang/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index eb89ec6880d7..5242d14319dd 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -114,6 +114,11 @@ let
     '') + ''
       rm $out/bin/c-index-test
 
+      # TODO(@sternenseemann): support scan-build{,-py} properly in clang-tools
+      # scan-build expects these to be in ../libexec. These scripts use perl and
+      # are left with impure shebangs to avoid an 100MB closure size increase.
+      moveToOutput "libexec/c*-analyzer" "$out"
+
       # Move scan-build-py (!) and its dependencies to $python
       moveToOutput "bin/scan-build-py" "$python"
       moveToOutput "lib/libear" "$python"
