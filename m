From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages_latest: 13 -> 12 on Darwin
Date: Thu, 18 Nov 2021 18:00:17 +0000
Message-ID: <146517.patch.e71e808af7a4@nixpkgs.nixlore.dev>
In-Reply-To: <146517@nixpkgs.nixlore.dev>
References: <146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146517/commits/e71e808af7a4c8e9afef83a09097612e451ddbf3
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a8f56623102..0951c802865b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12524,7 +12524,9 @@ with pkgs;
     stdenv = gcc7Stdenv;
   }));
 
-  llvmPackages_latest = llvmPackages_13;
+  # FIXME: llvmPackages_13.libcxx is currently broken on Darwin, leaving Clang
+  # to be broken too.
+  llvmPackages_latest = if stdenv.isDarwin then llvmPackages_12 else llvmPackages_13;
 
   llvmPackages_rocm = recurseIntoAttrs (callPackage ../development/compilers/llvm/rocm { });
 
