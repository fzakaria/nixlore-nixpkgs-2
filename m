From: "Val Lorentz" <progval+git+nix@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mrustc-bootstrap: Recompile minicargo
Date: Thu, 06 Apr 2023 09:31:44 +0000
Message-ID: <224970.patch.70455de76d15@nixpkgs.nixlore.dev>
In-Reply-To: <224970@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970/commits/70455de76d1564a711d1d16caf3ef66063340641
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mrustc/bootstrap.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index 40aac0f159c1..95c4ec04037e 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     # Use shared mrustc/minicargo/llvm instead of rebuilding them
     "MRUSTC=${mrustc}/bin/mrustc"
-    "MINICARGO=${mrustc-minicargo}/bin/minicargo"
+    #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: uncomment this so minicargo doesn't get rebuilt
     "LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
     "RUSTC_TARGET=${rust.toRustTarget stdenv.targetPlatform}"
   ];
@@ -89,6 +89,7 @@ stdenv.mkDerivation rec {
     export OUTDIR_SUF=-${rustcVersion}
     export RUSTC_VERSION=${rustcVersion}
     export MRUSTC_TARGET_VER=${mrustcTargetVersion}
+    export MRUSTC_PATH=${mrustc}/bin/mrustc
 
     echo minicargo.mk: libs
     make -f minicargo.mk "''${flagsArray[@]}" LIBS
