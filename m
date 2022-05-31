From: "Tyler Slabinski" <tslabinski@slabity.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcachefs-tools: fix PATH for mount script
Date: Tue, 31 May 2022 02:07:40 +0000
Message-ID: <175548.patch.5d6730b2e36c@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548/commits/5d6730b2e36ca1f99dfcf174dab872d2daa28fb8
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bcachefs-tools/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 9abbe2e9a04a..b0bd6e132c59 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, makeWrapper
 , pkg-config
 , docutils
 , libuuid
@@ -18,6 +19,9 @@
 , nixosTests
 , fuse3
 , fuseSupport ? false
+, util-linux
+, coreutils
+, gawk
 }:
 
 stdenv.mkDerivation {
@@ -43,7 +47,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libuuid libscrypt libsodium keyutils liburcu zlib libaio
-    zstd lz4 python3Packages.pytest udev valgrind
+    zstd lz4 python3Packages.pytest udev valgrind makeWrapper
   ] ++ lib.optional fuseSupport fuse3;
 
   doCheck = false; # needs bcachefs module loaded on builder
@@ -54,6 +58,11 @@ stdenv.mkDerivation {
     rm tests/test_fuse.py
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/mount.bcachefs.sh \
+      --prefix PATH : "$out/bin:${lib.makeBinPath [ util-linux coreutils gawk ]}"
+  '';
+
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
   passthru.tests = {
