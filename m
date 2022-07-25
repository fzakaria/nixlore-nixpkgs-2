From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stage-1: split uboot initrd into own build
Date: Mon, 25 Jul 2022 18:28:25 +0000
Message-ID: <182853.patch.32ea13d58ef4@nixpkgs.nixlore.dev>
In-Reply-To: <182853@nixpkgs.nixlore.dev>
References: <182853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182853/commits/32ea13d58ef491cbec0a363d7ef647aa0ea28b38
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows uboot systems to access the initrd without the mkimage
wrapping.
---
 nixos/modules/system/boot/stage-1.nix        | 15 +++--
 pkgs/build-support/kernel/make-initrd-ng.nix | 28 +--------
 pkgs/build-support/kernel/make-initrd.nix    | 22 +------
 pkgs/build-support/kernel/make-initrd.sh     |  8 +--
 pkgs/build-support/kernel/wrap-initrd.nix    | 60 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 6 files changed, 77 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/build-support/kernel/wrap-initrd.nix

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index e35ccff29078..99241042e8a7 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -369,7 +369,7 @@ let
 
   # The closure of the init script of boot stage 1 is what we put in
   # the initial RAM disk.
-  initialRamdisk = pkgs.makeInitrd {
+  rawInitialRamdisk = pkgs.makeInitrd {
     name = "initrd-${kernel-name}";
     inherit (config.boot.initrd) compressor compressorArgs prepend;
 
@@ -417,10 +417,15 @@ let
         config.boot.initrd.extraFiles);
   };
 
+  initialRamdisk = pkgs.wrapInitrd {
+    inherit rawInitialRamdisk;
+    inherit (config.boot.initrd) compressor;
+  };
+
   # Script to add secret files to the initrd at bootloader update time
   initialRamdiskSecretAppender =
     let
-      compressorExe = initialRamdisk.compressorExecutableFunction pkgs;
+      compressorExe = rawInitialRamdisk.compressorExecutableFunction pkgs;
     in pkgs.writeScriptBin "append-initrd-secrets"
       ''
         #!${pkgs.bash}/bin/bash -e
@@ -463,7 +468,7 @@ let
          }
 
         (cd "$tmp" && find . -print0 | sort -z | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @-) | \
-          ${compressorExe} ${lib.escapeShellArgs initialRamdisk.compressorArgs} >> "$1"
+          ${compressorExe} ${lib.escapeShellArgs rawInitialRamdisk.compressorArgs} >> "$1"
       '';
 
 in
@@ -738,10 +743,10 @@ in
     ];
 
     system.build = mkMerge [
-      { inherit bootStage1 initialRamdiskSecretAppender extraUtils; }
+      { inherit bootStage1 initialRamdisk initialRamdiskSecretAppender extraUtils; }
 
       # generated in nixos/modules/system/boot/systemd/initrd.nix
-      (mkIf (!config.boot.initrd.systemd.enable) { inherit initialRamdisk; })
+      (mkIf (!config.boot.initrd.systemd.enable) { inherit rawInitialRamdisk; })
     ];
 
     system.requiredKernelConfig = with config.lib.kernelConfig; [
diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
index 5f0a70f8a969..8c548b9fc0d6 100644
--- a/pkgs/build-support/kernel/make-initrd-ng.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng.nix
@@ -44,21 +44,6 @@ in
 # can be used to add files in specified paths without them becoming
 # symlinks to store paths.
 , prepend ? []
-
-# Whether to wrap the initramfs in a u-boot image.
-, makeUInitrd ? stdenvNoCC.hostPlatform.linux-kernel.target == "uImage"
-
-# If generating a u-boot image, the architecture to use. The default
-# guess may not align with u-boot's nomenclature correctly, so it can
-# be overridden.
-# See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L81-106 for a list.
-, uInitrdArch ? stdenvNoCC.hostPlatform.linuxArch
-
-# The name of the compression, as recognised by u-boot.
-# See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L195-204 for a list.
-# If this isn't guessed, you may want to complete the metadata above and send a PR :)
-, uInitrdCompression ? _compressorMeta.ubootName or
-    (throw "Unrecognised compressor ${_compressorName}, please specify uInitrdCompression")
 }: runCommand name {
   compress = "${_compressorExecutable} ${lib.escapeShellArgs _compressorArgsReal}";
   passthru = {
@@ -66,13 +51,10 @@ in
     compressorArgs = _compressorArgsReal;
   };
 
-  inherit extension makeUInitrd uInitrdArch prepend;
-  ${if makeUInitrd then "uInitrdCompression" else null} = uInitrdCompression;
-
   passAsFile = ["contents"];
   contents = lib.concatMapStringsSep "\n" ({ object, symlink, ... }: "${object}\n${if symlink == null then "" else symlink}") contents + "\n";
 
-  nativeBuildInputs = [makeInitrdNGTool patchelf cpio] ++ lib.optional makeUInitrd ubootTools;
+  nativeBuildInputs = [makeInitrdNGTool patchelf cpio];
 } ''
   mkdir ./root
   make-initrd-ng "$contentsPath" ./root
@@ -83,11 +65,5 @@ in
   done
   (cd root && find * .[^.*] -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> "$out/initrd")
 
-  if [ -n "$makeUInitrd" ]; then
-      mkimage -A "$uInitrdArch" -O linux -T ramdisk -C "$uInitrdCompression" -d "$out/initrd" $out/initrd.img
-      # Compatibility symlink
-      ln -sf "initrd.img" "$out/initrd"
-  else
-      ln -s "initrd" "$out/initrd$extension"
-  fi
+  ln -s "initrd" "$out/initrd$extension"
 ''
diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
index 9c27a142f4b6..fe22cd90700d 100644
--- a/pkgs/build-support/kernel/make-initrd.nix
+++ b/pkgs/build-support/kernel/make-initrd.nix
@@ -54,21 +54,6 @@ in
 # can be used to add files in specified paths without them becoming
 # symlinks to store paths.
 , prepend ? []
-
-# Whether to wrap the initramfs in a u-boot image.
-, makeUInitrd ? stdenvNoCC.hostPlatform.linux-kernel.target == "uImage"
-
-# If generating a u-boot image, the architecture to use. The default
-# guess may not align with u-boot's nomenclature correctly, so it can
-# be overridden.
-# See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L81-106 for a list.
-, uInitrdArch ? stdenvNoCC.hostPlatform.linuxArch
-
-# The name of the compression, as recognised by u-boot.
-# See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L195-204 for a list.
-# If this isn't guessed, you may want to complete the metadata above and send a PR :)
-, uInitrdCompression ? _compressorMeta.ubootName or
-    (throw "Unrecognised compressor ${_compressorName}, please specify uInitrdCompression")
 }:
 let
   # !!! Move this into a public lib function, it is probably useful for others
@@ -76,14 +61,11 @@ let
     lib.concatStringsSep "-" (filter (x: !(isList x)) (split "[^a-zA-Z0-9_=.?-]+" x));
 
 in stdenvNoCC.mkDerivation rec {
-  inherit name makeUInitrd extension uInitrdArch prepend;
-
-  ${if makeUInitrd then "uInitrdCompression" else null} = uInitrdCompression;
+  inherit name extension prepend;
 
   builder = ./make-initrd.sh;
 
-  nativeBuildInputs = [ perl libarchive ]
-    ++ lib.optional makeUInitrd ubootTools;
+  nativeBuildInputs = [ perl libarchive ];
 
   compress = "${_compressorExecutable} ${lib.escapeShellArgs _compressorArgsReal}";
 
diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 8f64114d54c3..29a6f6ee5161 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -42,10 +42,4 @@ done
 (cd root && find * .[^.*] -exec touch -h -d '@1' '{}' +)
 (cd root && find * .[^.*] -print0 | sort -z | bsdtar --uid 0 --gid 0 -cnf - -T - | bsdtar --null -cf - --format=newc @- | eval -- $compress >> "$out/initrd")
 
-if [ -n "$makeUInitrd" ]; then
-    mkimage -A "$uInitrdArch" -O linux -T ramdisk -C "$uInitrdCompression" -d "$out/initrd" $out/initrd.img
-    # Compatibility symlink
-    ln -sf "initrd.img" "$out/initrd"
-else
-    ln -s "initrd" "$out/initrd$extension"
-fi
+ln -s "initrd" "$out/initrd$extension"
diff --git a/pkgs/build-support/kernel/wrap-initrd.nix b/pkgs/build-support/kernel/wrap-initrd.nix
new file mode 100644
index 000000000000..ffc1d4434973
--- /dev/null
+++ b/pkgs/build-support/kernel/wrap-initrd.nix
@@ -0,0 +1,60 @@
+# This derivation wraps 'rawInitialRamdisk' in a U-Boot image, if it has
+# detected that it is desirable, by checking if the kernel image is an 'uImage'
+
+let
+  # Some metadata on various compression programs, relevant to naming
+  # the initramfs file and, if applicable, generating a u-boot image
+  # from it.
+  compressors = import ./initrd-compressor-meta.nix;
+
+  # Get the basename of the actual compression program from the whole
+  # compression command, for the purpose of guessing the u-boot
+  # compression type and filename extension.
+  compressorName = fullCommand: builtins.elemAt (builtins.match "([^ ]*/)?([^ ]+).*" fullCommand) 1;
+in
+{ stdenvNoCC
+, lib
+, pkgsBuildHost
+, runCommand
+, ubootTools
+, rawInitialRamdisk
+
+  # Program used to compress the cpio archive; use "cat" for no compression.
+  # This can also be a function which takes a package set and returns the path to the compressor,
+  # such as `pkgs: "${pkgs.lzop}/bin/lzop"`.
+, compressor ? "gzip"
+, _compressorFunction ? if lib.isFunction compressor then compressor
+  else if ! builtins.hasContext compressor && builtins.hasAttr compressor compressors then compressors.${compressor}.executable
+  else _: compressor
+, _compressorExecutable ? _compressorFunction pkgsBuildHost
+, _compressorName ? compressorName _compressorExecutable
+, _compressorMeta ? compressors.${_compressorName} or { }
+
+  # If generating a u-boot image, the architecture to use. The default
+  # guess may not align with u-boot's nomenclature correctly, so it can
+  # be overridden.
+  # See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L81-106 for a list.
+, uInitrdArch ? stdenvNoCC.hostPlatform.linuxArch
+
+  # The name of the compression, as recognised by u-boot.
+  # See https://gitlab.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L195-204 for a list.
+  # If this isn't guessed, you may want to complete the metadata above and send a PR :)
+, uInitrdCompression ? _compressorMeta.ubootName or
+    (throw "Unrecognised compressor ${_compressorName}, please specify uInitrdCompression")
+}:
+
+if stdenvNoCC.hostPlatform.linux-kernel.target == "uImage"
+then
+  runCommand "uboot-${rawInitialRamdisk.name}"
+  {
+    nativeBuildInputs = [ ubootTools ];
+    inherit uInitrdArch uInitrdCompression;
+  } ''
+    mkdir -p $out
+    mkimage -A "$uInitrdArch" -O linux -T ramdisk -C "$uInitrdCompression" -d "${rawInitialRamdisk}/initrd" $out/initrd.img
+    # Compatibility symlink
+    ln -sf "initrd.img" "$out/initrd"
+  ''
+else
+  # No-op
+  rawInitialRamdisk
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8eb00942be8..d0a6d7e1ef9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -847,6 +847,8 @@ with pkgs;
   makeInitrdNG = callPackage ../build-support/kernel/make-initrd-ng.nix;
   makeInitrdNGTool = callPackage ../build-support/kernel/make-initrd-ng-tool.nix {};
 
+  wrapInitrd = callPackage ../build-support/kernel/wrap-initrd.nix;
+
   makeWrapper = makeShellWrapper;
 
   makeShellWrapper = makeSetupHook
