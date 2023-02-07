From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] Inline everything
Date: Tue, 07 Feb 2023 17:08:15 +0000
Message-ID: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/6d55fa38c9812e3f67d6a4990f5614671c260e7b
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/build-vm.nix   | 126 -----------
 .../compilers/opensmalltalk-vm/default.nix    | 204 ++++++++++++++++--
 .../compilers/opensmalltalk-vm/vms.nix        |  56 -----
 3 files changed, 189 insertions(+), 197 deletions(-)
 delete mode 100644 pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
 delete mode 100644 pkgs/development/compilers/opensmalltalk-vm/vms.nix

diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
deleted file mode 100644
index dc3c06675541..000000000000
--- a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchurl
-, alsa-lib
-, coreutils
-, file
-, freetype
-, gnugrep
-, libpulseaudio
-, libtool
-, libuuid
-, openssl
-, pango
-, pkg-config
-, xorg
-,
-}:
-let
-  owner = "OpenSmalltalk";
-  repo = "opensmalltalk-vm";
-  version = "202206021410";
-  commitHash = "c9fd36530d2c4030649e33020b7b91272a465e31";
-  srcHash= "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
-
-  src = fetchFromGitHub {
-    inherit owner repo;
-    rev = version;
-    hash = srcHash;
-  };
-in
-{ platformDir, vmName, configureFlagsArray, configureFlags }:
-stdenv.mkDerivation {
-  pname =
-    let vmNameNoDots = builtins.replaceStrings [ "." ] [ "-" ] vmName;
-    in "opensmalltalk-vm-${platformDir}-${vmNameNoDots}";
-  inherit version;
-
-  inherit src;
-
-  postPatch =
-    let
-      inherit (builtins) substring;
-      year = substring 0 4 version;
-      month = substring 4 2 version;
-      day = substring 6 2 version;
-      hour = substring 8 2 version;
-      minute = substring 10 2 version;
-      date = "${year}-${month}-${day}T${hour}:${minute}+0000";
-      abbrevHash = substring 0 12 commitHash;
-    in
-    ''
-      vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")
-      vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
-      for vmVersionFile in $vmVersionFiles; do
-        substituteInPlace "$vmVersionFile" \
-          --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
-          --replace "\$URL\$" "\$URL: ${src.url} \$" \
-          --replace "\$Rev\$" "\$Rev: ${version} \$" \
-          --replace "\$CommitHash\$" "\$CommitHash: ${abbrevHash} \$"
-      done
-      patchShebangs --build ./building/${platformDir} scripts
-      substituteInPlace ./platforms/unix/config/mkmf \
-        --replace "/bin/rm" "rm"
-      substituteInPlace ./platforms/unix/config/configure \
-        --replace "/usr/bin/file" "file" \
-        --replace "/usr/bin/pkg-config" "pkg-config" \
-    '';
-
-  preConfigure = ''
-    cd building/${platformDir}/${vmName}/build
-    ../../../../scripts/checkSCCSversion && exit 1
-    cp ../plugins.int ../plugins.ext .
-    configureFlagsArray=${configureFlagsArray}
-  '';
-
-  configureScript = "../../../../platforms/unix/config/configure";
-
-  inherit configureFlags;
-
-  buildFlags = "all";
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    file
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    freetype
-    libpulseaudio
-    libtool
-    libuuid
-    openssl
-    pango
-    xorg.libX11
-    xorg.libXrandr
-  ];
-
-  postInstall = ''
-    rm "$out/squeak"
-    cd "$out/bin"
-    BIN="$(find ../lib -type f -name squeak)"
-    for f in $(find . -type f); do
-      rm "$f"
-      ln -s "$BIN" "$f"
-    done
-  '';
-
-  meta =
-    let
-      platform =
-        if platformDir == "linux64ARMv8" then "aarch64-linux"
-        else if platformDir == "linux64x64" then "x86_64-linux"
-        else throw "unexpected platformDir in meta.platform";
-    in
-    {
-      description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
-      homepage = "https://opensmalltalk.org/";
-      license = with lib.licenses; [ mit ];
-      maintainers = with lib.maintainers; [ jbaum98 ];
-      platforms = [ platform ];
-    };
-}
diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 77e42bf4bc52..5763301a7b43 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -1,20 +1,194 @@
-{ stdenv, lib, callPackage }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchurl
+, alsa-lib
+, coreutils
+, file
+, freetype
+, gnugrep
+, libpulseaudio
+, libtool
+, libuuid
+, openssl
+, pango
+, pkg-config
+, xorg
+}:
 let
-  vmData = import ./vms.nix;
-  buildVM = callPackage ./build-vm.nix { };
-  vmDerivs = builtins.mapAttrs
-    (platformDir: vms:
-      lib.mapAttrs'
-        (vmName: args: {
-          name = builtins.replaceStrings [ "." ] [ "-" ] vmName;
-          value = buildVM ({ inherit platformDir vmName; } // args);
-        })
-        vms)
-    vmData;
+  buildVM =
+    {
+      # VM-specific information, manually extracted from building/<platformDir>/<vmName>/build/mvm
+      platformDir
+    , vmName
+    , configureFlagsArray
+    , configureFlags
+    }:
+    let
+      owner = "OpenSmalltalk";
+      repo = "opensmalltalk-vm";
+      version = "202206021410";
+      commitHash = "c9fd36530d2c4030649e33020b7b91272a465e31";
+      srcHash = "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
+
+      src = fetchFromGitHub {
+        inherit owner repo;
+        rev = version;
+        hash = srcHash;
+      };
+    in
+    stdenv.mkDerivation {
+      pname =
+        let vmNameNoDots = builtins.replaceStrings [ "." ] [ "-" ] vmName;
+        in "opensmalltalk-vm-${platformDir}-${vmNameNoDots}";
+      inherit version;
+
+      inherit src;
+
+      postPatch =
+        let
+          inherit (builtins) substring;
+          year = substring 0 4 version;
+          month = substring 4 2 version;
+          day = substring 6 2 version;
+          hour = substring 8 2 version;
+          minute = substring 10 2 version;
+          date = "${year}-${month}-${day}T${hour}:${minute}+0000";
+          abbrevHash = substring 0 12 commitHash;
+        in
+        ''
+          vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")
+          vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
+          for vmVersionFile in $vmVersionFiles; do
+            substituteInPlace "$vmVersionFile" \
+              --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
+              --replace "\$URL\$" "\$URL: ${src.url} \$" \
+              --replace "\$Rev\$" "\$Rev: ${version} \$" \
+              --replace "\$CommitHash\$" "\$CommitHash: ${abbrevHash} \$"
+          done
+          patchShebangs --build ./building/${platformDir} scripts
+          substituteInPlace ./platforms/unix/config/mkmf \
+            --replace "/bin/rm" "rm"
+          substituteInPlace ./platforms/unix/config/configure \
+            --replace "/usr/bin/file" "file" \
+            --replace "/usr/bin/pkg-config" "pkg-config" \
+        '';
+
+      preConfigure = ''
+        cd building/${platformDir}/${vmName}/build
+        ../../../../scripts/checkSCCSversion && exit 1
+        cp ../plugins.int ../plugins.ext .
+        configureFlagsArray=${configureFlagsArray}
+      '';
+
+      configureScript = "../../../../platforms/unix/config/configure";
+
+      inherit configureFlags;
+
+      buildFlags = "all";
+
+      enableParallelBuilding = true;
+
+      nativeBuildInputs = [
+        file
+        pkg-config
+      ];
+
+      buildInputs = [
+        alsa-lib
+        freetype
+        libpulseaudio
+        libtool
+        libuuid
+        openssl
+        pango
+        xorg.libX11
+        xorg.libXrandr
+      ];
+
+      postInstall = ''
+        rm "$out/squeak"
+        cd "$out/bin"
+        BIN="$(find ../lib -type f -name squeak)"
+        for f in $(find . -type f); do
+          rm "$f"
+          ln -s "$BIN" "$f"
+        done
+      '';
+
+      meta = {
+        description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";
+        homepage = "https://opensmalltalk.org/";
+        license = with lib.licenses; [ mit ];
+        maintainers = with lib.maintainers; [ jakewaksbaum ];
+        platforms = [ stdenv.targetPlatform.system ];
+      };
+    };
+
 in
-if stdenv.targetPlatform.system == "aarch64-linux" then vmDerivs."linux64ARMv8"
-else if stdenv.targetPlatform.system == "x86_64-linux" then vmDerivs."linux64x64"
-else
+if stdenv.targetPlatform.system == "aarch64-linux" then
+  {
+    "squeak-cog-spur" = buildVM {
+      platformDir = "linux64ARMv8";
+      vmName = "squeak.cog.spur";
+      configureFlagsArray = ''(
+        CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
+        LIBS="-lrt"
+      )'';
+      configureFlags = [
+        "--with-vmversion=5.0"
+        "--with-src=src/spur64.cog"
+        "--without-npsqueak"
+        "--with-scriptname=spur64"
+        "--enable-fast-bitblt"
+      ];
+    };
+    "squeak-stack-spur" = buildVM {
+      platformDir = "linux64ARMv8";
+      vmName = "squeak.stack.spur";
+      configureFlagsArray = ''(
+        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
+        TARGET_ARCH="-march=armv8-a"
+      )'';
+      configureFlags = [
+        "--with-vmversion=5.0"
+        "--with-src=src/spur64.stack"
+        "--disable-cogit"
+        "--without-npsqueak"
+        "--with-scriptname=spur64"
+      ];
+    };
+  }
+else if stdenv.targetPlatform.system == "x86_64-linux" then {
+  "newspeak-cog-spur" = buildVM {
+    platformDir = "linux64x64";
+    vmName = "newspeak.cog.spur";
+    configureFlagsArray = ''(
+        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
+        TARGET_ARCH="-m64"
+      )'';
+    configureFlags = [
+      "--with-vmversion=5.0"
+      "--with-src=src/spur64.cog.newspeak"
+      "--without-vm-display-fbdev"
+      "--without-npsqueak"
+    ];
+  };
+  "squeak.cog.spur" = buildVM {
+    platformDir = "linux64x64";
+    vmName = "squeak.cog.spur";
+    configureFlagsArray = ''(
+        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
+        TARGET_ARCH="-m64"
+      )'';
+    configureFlags = [
+      "--with-vmversion=5.0"
+      "--with-src=src/spur64.cog"
+      "--with-scriptname=spur64"
+      "--without-npsqueak"
+    ];
+  };
+} else
   throw "Unsupported platform: only the following platforms are supported.
     - aarch64-linux
     - x86_64-linux
diff --git a/pkgs/development/compilers/opensmalltalk-vm/vms.nix b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
deleted file mode 100644
index 0da621c9d549..000000000000
--- a/pkgs/development/compilers/opensmalltalk-vm/vms.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  "linux64ARMv8" = {
-    "squeak.cog.spur" = {
-      configureFlagsArray = ''(
-        CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
-        LIBS="-lrt"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.cog"
-        "--without-npsqueak"
-        "--with-scriptname=spur64"
-        "--enable-fast-bitblt"
-      ];
-    };
-    "squeak.stack.spur" = {
-      configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
-        TARGET_ARCH="-march=armv8-a"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.stack"
-        "--disable-cogit"
-        "--without-npsqueak"
-        "--with-scriptname=spur64"
-      ];
-    };
-  };
-  "linux64x64" = {
-    "newspeak.cog.spur" = {
-      configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
-        TARGET_ARCH="-m64"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.cog.newspeak"
-        "--without-vm-display-fbdev"
-        "--without-npsqueak"
-      ];
-    };
-    "squeak.cog.spur" = {
-      configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
-        TARGET_ARCH="-m64"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.cog"
-        "--with-scriptname=spur64"
-        "--without-npsqueak"
-      ];
-    };
-  };
-}
