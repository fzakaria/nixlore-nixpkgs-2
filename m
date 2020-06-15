From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix cyclic dependency for Darwin cross-build
Date: Mon, 15 Jun 2020 18:57:25 +0000
Message-ID: <90526.patch.0ecc83774c1e@nixpkgs.nixlore.dev>
In-Reply-To: <90526@nixpkgs.nixlore.dev>
References: <90526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90526/commits/0ecc83774c1e642dd408bb3998c7d9562c4eaf40
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux shared objects built on Darwin contain superfluous rpaths,
causing a cyclic dependency between the out and lib outputs
---
 pkgs/development/compilers/gcc/9/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 978ad75a3d26..456caf24ebca 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
+{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs, patchelf
 , langC ? true, langCC ? true, langFortran ? false
 , langAda ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
@@ -256,6 +256,14 @@ stdenv.mkDerivation ({
 
   inherit (stdenv) is64bit;
 
+  # Linux shared objects built on Darwin contain superfluous rpaths,
+  # causing a cyclic dependency between the out and lib outputs
+  preFixup = optionalString (hostPlatform.isDarwin && targetPlatform.isLinux) ''
+    for file in $lib/*-linux*/lib/*.so.*.*.* ; do
+      isELF $file && ${patchelf}/bin/patchelf --shrink-rpath $file
+    done
+  '';
+
   meta = {
     homepage = "https://gcc.gnu.org/";
     license = stdenv.lib.licenses.gpl3Plus;  # runtime support libraries are typically LGPLv3+
