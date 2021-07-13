From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/development/compilers/spirv-llvm-translator/default.nix
Date: Tue, 13 Jul 2021 20:16:51 +0000
Message-ID: <130127.patch.68af1272b3d7@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127/commits/68af1272b3d70031c8b33fffcbb446208baaee80
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/spirv-llvm-translator/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 59349373fe3d..98c059392115 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -27,7 +27,9 @@ llvmPackages_12.stdenv.mkDerivation rec {
     "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
   ];
   # also make `llvm-spirv`
-  postBuild = "make llvm-spirv";
+  postBuild = ''
+    make llvm-spirv
+  '';
 
   doCheck = true;
 
