From: "Val Lorentz" <progval+git+nix@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mrustc-bootstrap: Document workarounds
Date: Thu, 06 Apr 2023 09:31:45 +0000
Message-ID: <224970.patch.9faa070404d7@nixpkgs.nixlore.dev>
In-Reply-To: <224970@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970/commits/9faa070404d743c3d2ab61f2bc2a5555b053c2cf
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mrustc/bootstrap.nix                | 2 +-
 .../compilers/mrustc/patches/0001-dont-download-rustc.patch    | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index 95c4ec04037e..a8bf26bacdfd 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     # Use shared mrustc/minicargo/llvm instead of rebuilding them
     "MRUSTC=${mrustc}/bin/mrustc"
-    #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: uncomment this so minicargo doesn't get rebuilt
+    #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: we need to rebuild minicargo locally so --manifest-overrides is applied
     "LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
     "RUSTC_TARGET=${rust.toRustTarget stdenv.targetPlatform}"
   ];
diff --git a/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch b/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
index 6fa2bca1ab44..7b92958af498 100644
--- a/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
+++ b/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
@@ -1,3 +1,6 @@
+The $(RUSTC_SRC_DL) file already exists, but for some reason Make wants to rebuild
+this target when it has $(RUSTC_SRC_TARBALL) as a dependency.
+
 --- a/minicargo.mk	2023-04-06 08:26:18.408817572 +0200
 +++ b/minicargo.mk	2023-04-06 08:27:11.553536996 +0200
 @@ -176,7 +176,7 @@
