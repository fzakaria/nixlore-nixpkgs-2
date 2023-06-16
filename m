From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Fri, 16 Jun 2023 16:52:04 +0000
Message-ID: <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
In-Reply-To: <238117@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117/commits/db5c7e86fd0e4a30ca5d0b8d607d0f0f29e3e273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor opensmalltalk-vm to define its packages regardless of
the target and use meta.platforms to descriminate. All packages
should be fully overrideable as well.

Flatten the local VM set into the top-level package set.
---
 .../compilers/opensmalltalk-vm/default.nix    | 195 +++++++++---------
 pkgs/top-level/all-packages.nix               |   3 +-
 2 files changed, 103 insertions(+), 95 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 3ee6953ba4de..1d0a634a54fd 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -15,70 +15,59 @@
 , pkg-config
 , xorg
 }:
+
 let
-  buildVM =
-    {
-      # VM-specific information, manually extracted from building/<platformDir>/<vmName>/build/mvm
-      platformDir
-    , vmName
-    , scriptName
-    , configureFlagsArray
-    , configureFlags
-    }:
-    let
+  baseFunc = { vmName, platforms }:
+    finalAttrs: {
+      inherit vmName;
+      pname = let
+        vmNameNoDots =
+          builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.vmName;
+      in "opensmalltalk-vm-${vmNameNoDots}";
+      version = finalAttrs.src.rev;
+
       src = fetchFromGitHub {
         owner = "OpenSmalltalk";
         repo = "opensmalltalk-vm";
         rev = "202206021410";
         hash = "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
       };
-    in
-    stdenv.mkDerivation {
-      pname =
-        let vmNameNoDots = builtins.replaceStrings [ "." ] [ "-" ] vmName;
-        in "opensmalltalk-vm-${platformDir}-${vmNameNoDots}";
-      version = src.rev;
-
-      inherit src;
-
-      postPatch =
-        ''
-          vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
-          for vmVersionFile in $vmVersionFiles; do
-            substituteInPlace "$vmVersionFile" \
-              --replace "\$Date\$" "\$Date: Thu Jan 1 00:00:00 1970 +0000 \$" \
-              --replace "\$URL\$" "\$URL: ${src.url} \$" \
-              --replace "\$Rev\$" "\$Rev: ${src.rev} \$" \
-              --replace "\$CommitHash\$" "\$CommitHash: 000000000000 \$"
-          done
-          patchShebangs --build ./building/${platformDir} scripts
-          substituteInPlace ./platforms/unix/config/mkmf \
-            --replace "/bin/rm" "rm"
-          substituteInPlace ./platforms/unix/config/configure \
-            --replace "/usr/bin/file" "file" \
-            --replace "/usr/bin/pkg-config" "pkg-config" \
-        '';
+
+      postPatch = ''
+        vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
+        for vmVersionFile in $vmVersionFiles; do
+          substituteInPlace "$vmVersionFile" \
+            --replace "\$Date\$" "\$Date: Thu Jan 1 00:00:00 1970 +0000 \$" \
+            --replace "\$URL\$" "\$URL: ${finalAttrs.src.url} \$" \
+            --replace "\$Rev\$" "\$Rev: ${finalAttrs.src.rev} \$" \
+            --replace "\$CommitHash\$" "\$CommitHash: 000000000000 \$"
+        done
+        patchShebangs --build ./building/$platformDir scripts
+        substituteInPlace ./platforms/unix/config/mkmf \
+          --replace "/bin/rm" "rm"
+        substituteInPlace ./platforms/unix/config/configure \
+          --replace "/usr/bin/file" "file" \
+          --replace "/usr/bin/pkg-config" "pkg-config" \
+      '';
 
       preConfigure = ''
-        cd building/${platformDir}/${vmName}/build
+        cd building/$platformDir/$vmName/build
         # Exits with non-zero code if the check fails, counterintuitively
         ../../../../scripts/checkSCCSversion && exit 1
         cp ../plugins.int ../plugins.ext .
-        configureFlagsArray=${configureFlagsArray}
       '';
 
       configureScript = "../../../../platforms/unix/config/configure";
 
-      configureFlags = [ "--with-scriptname=${scriptName}" ] ++ configureFlags;
+      CFLAGS = [ "-DNDEBUG" "-DDEBUGVM=0" ];
+
+      configureFlags = [ "--with-scriptname=${finalAttrs.scriptName}" ];
 
       buildFlags = "all";
 
       enableParallelBuilding = true;
 
-      nativeBuildInputs = [
-        file
-        pkg-config
-      ];
+      nativeBuildInputs = [ file pkg-config ];
 
       buildInputs = [
         alsa-lib
@@ -103,84 +92,102 @@ let
       '';
 
       meta = {
-        description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
-        mainProgram = scriptName;
+        description =
+          "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
+        mainProgram = finalAttrs.scriptName;
         homepage = "https://opensmalltalk.org/";
         license = with lib.licenses; [ mit ];
-        maintainers = with lib.maintainers; [ jakewaksbaum ];
-        platforms = [ stdenv.targetPlatform.system ];
+        maintainers = with lib.maintainers; [ jakewaksbaum ehmry ];
+        inherit platforms;
       };
     };
 
-  vmsByPlatform = {
-    "aarch64-linux" = {
-      "squeak-cog-spur" = buildVM {
+  buildVM = { vmName, platforms }:
+    stdenv.mkDerivation (final:
+      let
+        pkgFunc = platforms.${stdenv.targetPlatform.system} or (_: _: { });
+        prev = baseFunc {
+          inherit vmName;
+          platforms = builtins.attrNames platforms;
+        } final;
+      in prev // pkgFunc final prev);
+
+in {
+  squeak-cog-spur = buildVM {
+    vmName = "squeak.cog.spur";
+    platforms = {
+      aarch64-linux = (final: prev: {
+        scriptName = "squeak";
         platformDir = "linux64ARMv8";
+        CFLAGS = prev.CFLAGS ++ [
+          "-DMUSL"
+          "-D_GNU_SOURCE"
+          "-DUSEEVDEV"
+          "-DCOGMTVM=0"
+          "-DDUAL_MAPPED_CODE_ZONE=1"
+        ];
+        LIBS = [ "-lrt" ];
+        configureFlags = prev.configureFlags ++ [
+          "--with-vmversion=5.0"
+          "--with-src=src/spur64.cog"
+          "--without-npsqueak"
+          "--enable-fast-bitblt"
+        ];
+      });
+      x86_64-linux = (final: prev: {
         vmName = "squeak.cog.spur";
         scriptName = "squeak";
-        configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
-          LIBS="-lrt"
-        )'';
-        configureFlags = [
+        platformDir = "linux64x64";
+        CFLAGS = prev.CFLAGS ++ [ "-DCOGMTVM=0" ];
+        configureFlags = prev.configureFlags ++ [
           "--with-vmversion=5.0"
           "--with-src=src/spur64.cog"
           "--without-npsqueak"
-          "--enable-fast-bitblt"
         ];
-      };
+      });
+    };
+  };
 
-      "squeak-stack-spur" = buildVM {
-        platformDir = "linux64ARMv8";
-        vmName = "squeak.stack.spur";
+  squeak-stack-spur = buildVM {
+    vmName = "squeak.stack.spur";
+    platforms = {
+      aarch64-linux = (final: prev: {
         scriptName = "squeak";
-        configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
-        )'';
-        configureFlags = [
+        platformDir = "linux64ARMv8";
+        CFLAGS = prev.CFLAGS ++ [
+          "-DMUSL"
+          "-D_GNU_SOURCE"
+          "-DUSEEVDEV"
+          "-D__ARM_ARCH_ISA_A64"
+          "-DARM64"
+          "-D__arm__"
+          "-D__arm64__"
+          "-D__aarch64__"
+        ];
+        configureFlags = prev.configureFlags ++ [
           "--with-vmversion=5.0"
           "--with-src=src/spur64.stack"
           "--disable-cogit"
           "--without-npsqueak"
         ];
-      };
+      });
     };
+  };
 
-    "x86_64-linux" = {
-      "newspeak-cog-spur" = buildVM {
-        platformDir = "linux64x64";
-        vmName = "newspeak.cog.spur";
+  newspeak-cog-spur = buildVM {
+    vmName = "newspeak.cog.spur";
+    platforms = {
+      x86_64-linux = (final: prev: {
         scriptName = "newspeak";
-        configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0"
-        )'';
-        configureFlags = [
+        platformDir = "linux64x64";
+        configureFlags = prev.configureFlags ++ [
           "--with-vmversion=5.0"
           "--with-src=src/spur64.cog.newspeak"
           "--without-vm-display-fbdev"
           "--without-npsqueak"
         ];
-      };
-
-      "squeak-cog-spur" = buildVM {
-        platformDir = "linux64x64";
-        vmName = "squeak.cog.spur";
-        scriptName = "squeak";
-        configureFlagsArray = ''(
-          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DCOGMTVM=0"
-        )'';
-        configureFlags = [
-          "--with-vmversion=5.0"
-          "--with-src=src/spur64.cog"
-          "--without-npsqueak"
-        ];
-      };
+      });
     };
   };
 
-  platform = stdenv.targetPlatform.system;
-in
-  vmsByPlatform.${platform} or (throw (
-    "Unsupported platform ${platform}: only the following platforms are supported: " +
-    builtins.toString (builtins.attrNames vmsByPlatform)
-  ))
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d7dd6f27200..f947d64eb3a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16678,7 +16678,8 @@ with pkgs;
 
   ograc = callPackage ../development/tools/rust/ograc { };
 
-  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };
+  inherit (callPackages ../development/compilers/opensmalltalk-vm { })
+    squeak-cog-spur squeak-stack-spur newspeak-cog-spur;
 
   ravedude = callPackage ../development/tools/rust/ravedude { };
 
