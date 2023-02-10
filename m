From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_rocm.llvm: disable tests on aarch64-linux
Date: Fri, 10 Feb 2023 08:13:05 +0000
Message-ID: <215648.patch.3bf332fda181@nixpkgs.nixlore.dev>
In-Reply-To: <215648@nixpkgs.nixlore.dev>
References: <215648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215648/commits/3bf332fda181d4ada07d5fd8e37004007965464d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/rocm/llvm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/rocm/llvm.nix b/pkgs/development/compilers/llvm/rocm/llvm.nix
index f014676a1809..327963a7efa2 100644
--- a/pkgs/development/compilers/llvm/rocm/llvm.nix
+++ b/pkgs/development/compilers/llvm/rocm/llvm.nix
@@ -19,7 +19,7 @@
 , python3Packages
 , buildDocs ? true
 , buildMan ? true
-, buildTests ? true
+, buildTests ? !stdenv.isAarch64
 , targetName ? "llvm"
 , targetDir ? "llvm"
 , targetProjects ? [ ]
