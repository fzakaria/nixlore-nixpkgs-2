From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: Update qemu to qemu 5.0.0
Date: Sat, 06 Jun 2020 17:22:54 +0000
Message-ID: <89678.patch.36a3fd4c7cfc@nixpkgs.nixlore.dev>
In-Reply-To: <89678@nixpkgs.nixlore.dev>
References: <89678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89678/commits/36a3fd4c7cfc3fdc9b8934906d0b7b2f9d274e4c
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily being done since I want raspi3 support,
however it appears that our qemu is at least a month old
---
 pkgs/applications/virtualization/qemu/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index d6611e20a9c1..3849e137edd1 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -35,7 +35,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "4.2.0";
+  version = "5.0.0";
   pname = "qemu"
     + stdenv.lib.optionalString xenSupport "-xen"
     + stdenv.lib.optionalString hostCpuOnly "-host-cpu-only"
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://wiki.qemu.org/download/qemu-${version}.tar.bz2";
-    sha256 = "1gczv8hn3wqci86css3mhzrppp3z8vppxw25l08j589k6bvz7x1w";
+    sha256 = "1ysyax70ljih46b87fd6rvrm1y0vvkmnmylr2qpgd2kf18fzhs63";
   };
 
   nativeBuildInputs = [ python python.pkgs.sphinx pkgconfig flex bison ];
@@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./no-etc-install.patch
+];
+foo = [
     ./fix-qemu-ga.patch
     ./9p-ignore-noatime.patch
     (fetchpatch {
