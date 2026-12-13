From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gccNGPackages.gcc-unwrapped: add bashNonInteractive for mkinstalldirs
Date: Sun, 13 Dec 2026 20:38:28 +0000
Message-ID: <602013.patch.c244c4d96de4@nixpkgs.nixlore.dev>
In-Reply-To: <602013@nixpkgs.nixlore.dev>
References: <602013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602013/commits/c244c4d96de42b20ea4d93d7d91614974f9a02fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 53fe7676ffcf..7f3648622015 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   stdenv,
   gcc_meta,
   release_version,
@@ -313,6 +314,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libbacktrace
+    bashNonInteractive # Shebang of libexec/gcc/*/*/install-tools/mkinstalldirs
     gmp
     libmpc
     mpfr
