From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/common-path.nix: move to stdenv/generic/
Date: Sat, 30 Jul 2022 13:47:18 +0000
Message-ID: <183967.patch.9d59a4df78af@nixpkgs.nixlore.dev>
In-Reply-To: <183967@nixpkgs.nixlore.dev>
References: <183967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183967/commits/9d59a4df78af3c3d76f84319b40fc654ef186178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do this since it is part of the generic stdenv/`mkDerivation`
infrastructure, rather than being a bootstrapping strategy.
---
 pkgs/misc/my-env/default.nix        |  2 +-
 pkgs/stdenv/common-path.nix         | 23 -----------------------
 pkgs/stdenv/darwin/default.nix      |  2 +-
 pkgs/stdenv/generic/common-path.nix | 23 +++++++++++++++++++++++
 pkgs/stdenv/linux/default.nix       |  2 +-
 pkgs/stdenv/nix/default.nix         |  2 +-
 6 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/stdenv/common-path.nix
 create mode 100644 pkgs/stdenv/generic/common-path.nix

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index 8a35525b3e82..df4c8fc6b63d 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -73,7 +73,7 @@ mkDerivation {
   };
 
   buildPhase = let
-    initialPath = import ../../stdenv/common-path.nix { inherit pkgs; };
+    initialPath = import ../../stdenv/generic/common-path.nix { inherit pkgs; };
   in ''
     set -x
     mkdir -p "$out/dev-envs" "$out/nix-support" "$out/bin"
diff --git a/pkgs/stdenv/common-path.nix b/pkgs/stdenv/common-path.nix
deleted file mode 100644
index 8c1acfb50dd6..000000000000
--- a/pkgs/stdenv/common-path.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{pkgs}: [
-  pkgs.coreutils
-  pkgs.findutils
-  pkgs.diffutils
-  pkgs.gnused
-  pkgs.gnugrep
-  pkgs.gawk
-  pkgs.gnutar
-  pkgs.gzip
-  pkgs.bzip2.bin
-  pkgs.gnumake
-  pkgs.bash
-  pkgs.patch
-  pkgs.xz.bin
-
-  # The `file` command is added here because an enormous number of
-  # packages have a vendored dependency upon `file` in their
-  # `./configure` script, due to libtool<=2.4.6, or due to
-  # libtool>=2.4.7 in which the package author decided to set FILECMD
-  # when running libtoolize.  In fact, file-5.4.6 *depends on itself*
-  # and tries to invoke `file` from its own ./configure script.
-  pkgs.file
-]
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index bbc15bad2620..ff56f1de0226 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -683,7 +683,7 @@ rec {
       __stdenvImpureHostDeps = commonImpureHostDeps;
       __extraImpureHostDeps = commonImpureHostDeps;
 
-      initialPath = import ../common-path.nix { inherit pkgs; };
+      initialPath = import ../generic/common-path.nix { inherit pkgs; };
       shell = "${pkgs.bash}/bin/bash";
 
       cc = pkgs."${finalLlvmPackages}".libcxxClang;
diff --git a/pkgs/stdenv/generic/common-path.nix b/pkgs/stdenv/generic/common-path.nix
new file mode 100644
index 000000000000..8c1acfb50dd6
--- /dev/null
+++ b/pkgs/stdenv/generic/common-path.nix
@@ -0,0 +1,23 @@
+{pkgs}: [
+  pkgs.coreutils
+  pkgs.findutils
+  pkgs.diffutils
+  pkgs.gnused
+  pkgs.gnugrep
+  pkgs.gawk
+  pkgs.gnutar
+  pkgs.gzip
+  pkgs.bzip2.bin
+  pkgs.gnumake
+  pkgs.bash
+  pkgs.patch
+  pkgs.xz.bin
+
+  # The `file` command is added here because an enormous number of
+  # packages have a vendored dependency upon `file` in their
+  # `./configure` script, due to libtool<=2.4.6, or due to
+  # libtool>=2.4.7 in which the package author decided to set FILECMD
+  # when running libtoolize.  In fact, file-5.4.6 *depends on itself*
+  # and tries to invoke `file` from its own ./configure script.
+  pkgs.file
+]
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 723ebf24fe52..f04d21e1c2f1 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -397,7 +397,7 @@ in
       preHook = commonPreHook;
 
       initialPath =
-        ((import ../common-path.nix) {pkgs = prevStage;});
+        ((import ../generic/common-path.nix) {pkgs = prevStage;});
 
       extraNativeBuildInputs = [ prevStage.patchelf ] ++
         # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index 2fb19992bc1e..e9e9936ccd80 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -21,7 +21,7 @@ bootStages ++ [
         export NIX_IGNORE_LD_THROUGH_GCC=1
       '';
 
-      initialPath = (import ../common-path.nix) { pkgs = prevStage; };
+      initialPath = (import ../generic/common-path.nix) { pkgs = prevStage; };
 
       cc = import ../../build-support/cc-wrapper {
         inherit lib;
