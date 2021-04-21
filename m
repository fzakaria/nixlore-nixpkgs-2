From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] systemd-initrd: Remove defunct make-initrd.nix and find-libs.nix
Date: Wed, 21 Apr 2021 01:45:22 +0000
Message-ID: <120015.patch.78d09d5d9eea@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/78d09d5d9eea1259f96b366d640ccbfb5983e6c2
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/find-libs.nix   | 46 ------------
 nixos/modules/system/boot/make-initrd.nix | 91 -----------------------
 nixos/modules/system/boot/stage-1.nix     | 20 ++++-
 3 files changed, 17 insertions(+), 140 deletions(-)
 delete mode 100644 nixos/modules/system/boot/find-libs.nix
 delete mode 100644 nixos/modules/system/boot/make-initrd.nix

diff --git a/nixos/modules/system/boot/find-libs.nix b/nixos/modules/system/boot/find-libs.nix
deleted file mode 100644
index f683f2b05315..000000000000
--- a/nixos/modules/system/boot/find-libs.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ writeShellScriptBin, patchelf }:
-
-writeShellScriptBin "find-libs" ''
-  set -euo pipefail
-
-  declare -A seen
-  declare -a left
-
-  patchelf="${patchelf}/bin/patchelf"
-
-  function add_needed {
-    rpath="$($patchelf --print-rpath $1)"
-    dir="$(dirname $1)"
-    for lib in $($patchelf --print-needed $1); do
-      left+=("$lib" "$rpath" "$dir")
-    done
-  }
-
-  add_needed $1
-
-  while [ ''${#left[@]} -ne 0 ]; do
-    next=''${left[0]}
-    rpath=''${left[1]}
-    ORIGIN=''${left[2]}
-    left=("''${left[@]:3}")
-    if [ -z ''${seen[$next]+x} ]; then
-      seen[$next]=1
-
-      IFS=: read -ra paths <<< $rpath
-      res=
-      for path in "''${paths[@]}" $ORIGIN; do
-        path=$(eval "echo $path")
-        if [ -f "$path/$next" ]; then
-            res="$path/$next"
-            echo "$res"
-            add_needed "$res"
-            break
-        fi
-      done
-      if [ -z "$res" ]; then
-        echo "Couldn't satisfy dependency $next" >&2
-        exit 1
-      fi
-    fi
-  done
-''
diff --git a/nixos/modules/system/boot/make-initrd.nix b/nixos/modules/system/boot/make-initrd.nix
deleted file mode 100644
index 55cf636b8e59..000000000000
--- a/nixos/modules/system/boot/make-initrd.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-let
-  # Some metadata on various compression programs, relevant to naming
-  # the initramfs file and, if applicable, generating a u-boot image
-  # from it.
-  compressors = import ../../../../pkgs/build-support/kernel/initrd-compressor-meta.nix;
-  # Get the basename of the actual compression program from the whole
-  # compression command, for the purpose of guessing the u-boot
-  # compression type and filename extension.
-  compressorName = fullCommand: builtins.elemAt (builtins.match "([^ ]*/)?([^ ]+).*" fullCommand) 1;
-in
-{ lib, stdenvNoCC, writeShellScript, findLibs, jq, coreutils, gzip, cpio, findutils, gnugrep, rsync, pkgsBuildHost
-# Name of the derivation (not of the resulting file!)
-, name ? "initrd"
-
-# Program used to compress the cpio archive; use "cat" for no compression.
-# This can also be a function which takes a package set and returns the path to the compressor,
-# such as `pkgs: "${pkgs.lzop}/bin/lzop"`.
-, compressor ? "gzip"
-, _compressorFunction ?
-  if lib.isFunction compressor then compressor
-  else if ! builtins.hasContext compressor && builtins.hasAttr compressor compressors then compressors.${compressor}.executable
-  else _: compressor
-, _compressorExecutable ? _compressorFunction pkgsBuildHost
-, _compressorName ? compressorName _compressorExecutable
-, _compressorMeta ? compressors.${_compressorName} or {}
-
-# List of arguments to pass to the compressor program, or null to use its defaults
-, compressorArgs ? null
-, _compressorArgsReal ? if compressorArgs == null then _compressorMeta.defaultArgs or [] else compressorArgs
-
-# Filename extension to use for the compressed initramfs. This is
-# included for clarity, but $out/initrd will always be a symlink to
-# the final image.
-# If this isn't guessed, you may want to complete the metadata above and send a PR :)
-, extension ? _compressorMeta.extension or
-    (throw "Unrecognised compressor ${_compressorName}, please specify filename extension")
-
-, contents ? [ ]
-}:
-
-stdenvNoCC.mkDerivation {
-  name = "initrd";
-
-  __structuredAttrs = true;
-
-  inherit contents extension;
-  PATH =
-    lib.concatMapStringsSep ":" (p: "${p}/bin") [ findLibs jq coreutils cpio findutils gnugrep rsync ];
-
-  compress = "${_compressorExecutable} ${lib.escapeShellArgs _compressorArgsReal}";
-  passthru = {
-    compressorExecutableFunction = _compressorFunction;
-    compressorArgs = _compressorArgsReal;
-  };
-
-  builder = writeShellScript "builder" ''
-    set -euo pipefail
-    source .attrs.sh
-    export out=''${outputs[out]}
-
-    mkdir root
-
-    jq -cMr '.contents[] | [.object, .symlink, .executable][]' < .attrs.json \
-    | while read -r obj && read -r sym && read -r exe; do
-      test -d "$obj" && obj="$obj/"
-      mkdir -p "root/$(dirname "$obj")"
-      (set -x; rsync -a "$obj" "root/$obj")
-
-      if [ "$sym" != null ]; then
-        mkdir -p "root/$(dirname "$sym")"
-        ln -s "$obj" "root/$sym"
-      fi
-
-      if [ "$exe" = true ]; then
-        find "$obj" -executable -type f | while read -r f; do
-          (head -c 4 "$f" | grep ELF > /dev/null) || continue
-          (find-libs "$f" || true) | while read -r lib; do
-            if [ ! -e "root/$lib" ]; then
-              mkdir -p "$(dirname "root/$lib")"
-              cp --preserve=all "$lib" "root/$lib"
-            fi
-          done
-        done
-      fi
-    done
-
-    mkdir "$out"
-    (cd root && find * -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> $out/initrd)
-    ln -s initrd $out/initrd$extension
-  '';
-}
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 88cbacf2e283..f3f0bb6ec8fb 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -30,20 +30,34 @@ let
   # mounting `/`, like `/` on a loopback).
   fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
 
-  # A utility for enumerating the shared-library dependencies of a program
-  findLibs = pkgs.buildPackages.callPackage ./find-libs.nix {};
-
   extraUnitsObjects = map (u: { object = u; }) (builtins.attrValues config.boot.initrd.extraUnits
     ++ lib.concatLists (lib.mapAttrsToList (_: builtins.attrValues) config.boot.initrd.unitOverrides));
   systemdUnits = pkgs.callPackage ./systemd-units.nix {
     inherit systemd;
     inherit (config.boot.initrd) extraUnits unitOverrides;
+    systemdPackages = config.boot.initrd.systemd.packages;
   };
 
   fstab = pkgs.writeText "fstab" (lib.concatMapStringsSep "\n"
     ({ fsType, mountPoint, device, options, ... }:
       "${device} /sysroot${mountPoint} ${fsType} ${lib.concatStringsSep "," options}") fileSystems);
 
+  groups = [
+    "root"
+    "tty"
+    "dialout"
+    "kmem"
+    "input"
+    "video"
+    "render"
+    "audio"
+    "lp"
+    "disk"
+    "cdrom"
+    "tape"
+    "kvm"
+  ];
+
   initrdUdevRules = pkgs.runCommandNoCC "udev-rules" { udevPackages = [ systemd pkgs.lvm2 ]; } ''
     mkdir -p $out/lib/udev
     for p in $udevPackages; do
