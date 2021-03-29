From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Apply suggestions from code review
Date: Mon, 29 Mar 2021 17:04:05 +0000
Message-ID: <117955.patch.154fb6a3d983@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/154fb6a3d9830002cf639a7b6b11ff2d70878670
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/filesystems/nullfs/default.nix | 31 ++++++++++++-----------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
index 149fca193aec..10624b9b3f44 100644
--- a/pkgs/tools/filesystems/nullfs/default.nix
+++ b/pkgs/tools/filesystems/nullfs/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, fetchFromGitHub, kernel }:
+
 stdenv.mkDerivation rec {
   pname = "nullfs";
   version = "0.3-git";
@@ -8,26 +9,16 @@ stdenv.mkDerivation rec {
   # * this is an improved version of https://github.com/xrgtn/nullfs
   name = "${pname}-${version}+linux-${kernel.version}";
   moduleName = "nullfs";
-  meta = with lib; {
-    description = "a virtual black hole file system that behaves like /dev/null";
-    longDescription = ''
-      usage:
-      modprobe nullfs
-      mkdir /tmp/nullfs
-      mount -t nullfs nullfs /tmp/nullfs
-    '';
-    homepage = "https://github.com/abbbi/nullfsvfs";
-    license = licenses.gpl1;
-    platforms = platforms.linux;
-  };
   src = fetchFromGitHub {
     owner = "abbbi";
     repo = "nullfsvfs";
     rev = "802930fb0e66c3e0ba7c81f2c87caa1dcd874b3f";
     sha256 = "13qqc29jaa9s8hb7bvkrv4vfzy9cfmjdpmd4rysppi8x6cdlzhva";
   };
+
   hardeningDisable = [ "pic" "format" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
+
   buildPhase = ''
     # workaround for 'permission denied' with M="$src"
     mkdir "$out"
@@ -36,14 +27,24 @@ stdenv.mkDerivation rec {
     make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" modules
   '';
   installPhase = ''
-    # install to initrd
-    #make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" INSTALL_MOD_PATH="$out" modules_install
     # install to userspace
     mkdir -p $out/lib/modules/${kernel.modDirVersion}/extra
     xz $out/build/${moduleName}.ko
     mv $out/build/${moduleName}.ko.xz $out/lib/modules/${kernel.modDirVersion}/extra/
     # remove temp files
     chmod -R +w $out/build
-    rm -rf $out/build
+    rm -r $out/build
   '';
+  meta = with lib; {
+    description = "Virtual black hole file system that behaves like /dev/null";
+    longDescription = ''
+      usage:
+      modprobe nullfs
+      mkdir /tmp/nullfs
+      mount -t nullfs nullfs /tmp/nullfs
+    '';
+    homepage = "https://github.com/abbbi/nullfsvfs";
+    license = licenses.gpl1;
+    platforms = platforms.linux;
+  };
 }
