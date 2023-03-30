From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: make Crystal default target match Nix target platform
Date: Thu, 30 Mar 2023 11:18:09 +0000
Message-ID: <223901.patch.cafea3e9a9aa@nixpkgs.nixlore.dev>
In-Reply-To: <223901@nixpkgs.nixlore.dev>
References: <223901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223901/commits/cafea3e9a9aa68ec6f51c45fb17c977406c59e74
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building the Crystal compiler, it picks a default LLVM target
triple by either looking at the env var CRYSTAL_CONFIG_TARGET if set, or
by calling LLVMGetDefaultTargetTriple on the linked LLVM.

On nix linux builds of Crystal using the LLVM function seems to be fine.
However on MacOS, it can cause a mismatch with nix's MacOS stdenv.

stdenv.targetPlatform.darwinMinVersion defaults to "11.0" and this makes
it's way into all the clang and ld wrapper scripts. However, the default
LLVM target can be something such as "aarch64-apple-darwin22.3.0" which
would translate to kernel version 13. Then Crystal would build .o files
targeting 13, and the wrapped clang/ld would try and link them to be
compatible with 11 and generate hundreds of warning messages such as
"<file> was built for newer macOS version (13.0) than being linked (11.0)".

By setting the CRYSTAL_CONFIG_TARGET to match the nix targetPlatform,
the default target for the compiler becomes just "aarch64-apple-darwin",
and everything works as expected.

On linux setting this env var has no effect, since the LLVM detected
triple matches that of the nix targetPlatform.
---
 pkgs/development/compilers/crystal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 173cd93f34d5..6613bdc5a046 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -174,6 +174,7 @@ let
 
       makeFlags = [
         "CRYSTAL_CONFIG_VERSION=${version}"
+        "CRYSTAL_CONFIG_TARGET=${stdenv.targetPlatform.config}"
         "progress=1"
       ];
 
