From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: allow to be built on remote builder
Date: Wed, 02 Dec 2020 09:32:51 +0000
Message-ID: <105675.patch.ada05896724f@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675/commits/ada05896724fb23fd1b492750d744da3895a82d0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building a kernel for a different architecture, the build
fails because `preferLocalBuild` tries to run the wrong binaries
locally (i.e. aarch64 binaries on x86-64).
---
 .../linux/kernel/manual-config.nix            | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 3bdb8c4f2973..fcc6942ea3a0 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -54,12 +54,21 @@ let
   # Dependencies that are required to build kernel modules
   moduleBuildDependencies = optional (stdenv.lib.versionAtLeast version "4.14") libelf;
 
-  installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
-    #!${stdenv.shell} -e
-    mkdir -p $4
-    cp -av $2 $4
-    cp -av $3 $4
-  ''; };
+  installkernel = (writeTextFile {
+    name = "installkernel";
+    executable = true;
+
+    text = ''
+      #!${stdenv.shell} -e
+      mkdir -p $4
+      cp -av $2 $4
+      cp -av $3 $4
+    '';
+  }).overrideAttrs (old: {
+    # allows to build kernels for a different architecture
+    # to be build on a remote builder
+    preferLocalBuild = false;
+  });
 
   commonMakeFlags = [
     "O=$(buildRoot)"
