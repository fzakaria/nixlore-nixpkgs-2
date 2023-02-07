From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 07 Feb 2023 17:08:10 +0000
Message-ID: <215158.patch.a36d1107a89d@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/a36d1107a89d60966940a139a80e44e2ff2d8c09
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/build-vm.nix   | 99 +++++++++++++++++++
 .../compilers/opensmalltalk-vm/default.nix    | 20 ++++
 .../compilers/opensmalltalk-vm/vms.nix        | 30 ++++++
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 152 insertions(+)
 create mode 100644 pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
 create mode 100644 pkgs/development/compilers/opensmalltalk-vm/default.nix
 create mode 100644 pkgs/development/compilers/opensmalltalk-vm/vms.nix

diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
new file mode 100644
index 000000000000..d1d6d3af2250
--- /dev/null
+++ b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
@@ -0,0 +1,99 @@
+{ lib , stdenv , fetchFromGitHub , fetchurl
+, alsa-lib , coreutils , file , freetype , gnugrep , libpulseaudio
+, libtool , libuuid , openssl , pango , pkg-config , xorg,
+}:
+let
+  owner = "OpenSmalltalk";
+  repo = "opensmalltalk-vm";
+  version = "202206021410";
+in
+{ platformDir, vmName, configureFlagsArray, configureFlags }:
+stdenv.mkDerivation {
+  pname =
+    let vmNameNoDots = builtins.replaceStrings [ "." ] [ "-" ] vmName;
+    in "opensmalltalk-vm-${platformDir}-${vmNameNoDots}";
+  inherit version;
+
+  src = fetchFromGitHub {
+    inherit owner repo;
+    rev = version;
+    hash = "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
+  };
+
+  postPatch =
+    let
+      inherit (builtins) substring;
+      url = "https://github.com/${owner}/${repo}.git";
+      year = substring 0 4 version;
+      month = substring 4 2 version;
+      day = substring 6 2 version;
+      hour = substring 8 2 version;
+      minute = substring 10 2 version;
+      date = "${year}-${month}-${day}T${hour}:${minute}+0000";
+      commitHash = fetchurl {
+        url = "https://api.github.com/repos/${owner}/${repo}/commits/${version}";
+        curlOpts = "--header Accept:application/vnd.github.v3.sha";
+        hash = "sha256-jhj+bngESaWC69T/fz9rMSFIvcqn7h001QMShMDrnkc=";
+      };
+      abbrevHash = substring 0 12 (builtins.readFile commitHash);
+    in
+    ''
+      vmVersionDate=$(date -u '+%a %b %-d %T %Y %z' -d "${date}")
+      vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
+      for vmVersionFile in $vmVersionFiles; do
+        substituteInPlace "$vmVersionFile" \
+          --replace "\$Date\$" "\$Date: ''${vmVersionDate} \$" \
+          --replace "\$URL\$" "\$URL: ${url} \$" \
+          --replace "\$Rev\$" "\$Rev: ${version} \$" \
+          --replace "\$CommitHash\$" "\$CommitHash: ${abbrevHash} \$"
+      done
+      patchShebangs --build ./building/${platformDir} scripts
+      substituteInPlace ./platforms/unix/config/mkmf \
+        --replace "/bin/rm" "rm"
+      substituteInPlace ./platforms/unix/config/configure \
+        --replace "/usr/bin/file" "file" \
+        --replace "/usr/bin/pkg-config" "pkg-config" \
+    '';
+
+  preConfigure = ''
+    cd building/${platformDir}/${vmName}/build
+    ../../../../scripts/checkSCCSversion && exit 1
+    cp ../plugins.int ../plugins.ext .
+    configureFlagsArray=${configureFlagsArray}
+  '';
+
+  configureScript = "../../../../platforms/unix/config/configure";
+
+  inherit configureFlags;
+
+  buildFlags = "all";
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    file
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    freetype
+    libpulseaudio
+    libtool
+    libuuid
+    openssl
+    pango
+    xorg.libX11
+    xorg.libXrandr
+  ];
+
+  postInstall = ''
+    rm "$out/squeak"
+    cd "$out/bin"
+    BIN="$(find ../lib -type f -name squeak)"
+    for f in $(find . -type f); do
+      rm "$f"
+      ln -s "$BIN" "$f"
+    done
+  '';
+}
diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
new file mode 100644
index 000000000000..624e5d6d90e8
--- /dev/null
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, lib, callPackage }:
+let
+  vmData = import ./vms.nix;
+  buildVM = callPackage ./build-vm.nix { };
+  vmDerivs = builtins.mapAttrs
+    (platformDir: vms:
+      lib.mapAttrs'
+        (vmName: args: {
+          name = builtins.replaceStrings [ "." ] [ "-" ] vmName;
+          value = buildVM ({ inherit platformDir vmName; } // args);
+        })
+        vms)
+    vmData;
+in
+if stdenv.targetPlatform.system == "aarch64-linux"
+then vmDerivs."linux64ARMv8"
+else
+  throw "Unsupported platform: only the following platforms are supported.
+    - aarch64-linux
+  "
diff --git a/pkgs/development/compilers/opensmalltalk-vm/vms.nix b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
new file mode 100644
index 000000000000..1423c68f3264
--- /dev/null
+++ b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
@@ -0,0 +1,30 @@
+{
+  "linux64ARMv8" = {
+    "squeak.cog.spur" = {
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
+    "squeak.stack.spur" = {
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
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17d65f3e7438..60c10f594135 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16352,7 +16352,10 @@ with pkgs;
 
   ograc = callPackage ../development/tools/rust/ograc { };
 
+  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };
+
   ravedude = callPackage ../development/tools/rust/ravedude { };
+
   rhack = callPackage ../development/tools/rust/rhack { };
   roogle = callPackage ../development/tools/rust/roogle { };
   rustfmt = rustPackages.rustfmt;
