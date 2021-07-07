From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: add PGO support
Date: Wed, 07 Jul 2021 06:34:24 +0000
Message-ID: <129503.patch.e8f1886e387d@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503/commits/e8f1886e387df1137c8fc71b59ba41bff5044a3d
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PGO is currently Linux 64-bit only.

Updating Firefox requires some manual assistance which is unwanted. At
the moment the PGO data is fetched from Mozilla's CI and needs to have
its hash updated manually.

The revision for the PGO data is automatically fetched and updated
which when doing a typical update of Firefox. However, it involves
downloading the Firefox source which is slow. It is also sort of a hack
in that, it passes through rev and update-source-version allows you to
specify a revision.
---
 .../networking/browsers/firefox/common.nix    | 41 +++++++++++++++----
 .../networking/browsers/firefox/packages.nix  | 21 ++++++++++
 .../networking/browsers/firefox/update.nix    | 12 +++++-
 3 files changed, 65 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 2d2073b80b04..627864c6c5b7 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -1,5 +1,5 @@
-{ pname, ffversion, meta, updateScript ? null
-, src, unpackPhase ? null, patches ? []
+{ pname, ffversion, rev, meta, updateScript ? null
+, src, unpackPhase ? null, patches ? [], pgodata
 , extraNativeBuildInputs ? [], extraConfigureFlags ? [], extraMakeFlags ? [], tests ? [] }:
 
 { lib, stdenv, pkg-config, pango, perl, python3, zip
@@ -9,7 +9,7 @@
 , hunspell, libevent, libstartup_notification
 , libvpx_1_8
 , icu67, libpng, jemalloc, glib, pciutils
-, autoconf213, which, gnused, rustPackages, rustPackages_1_45
+, autoconf213, which, gnused, rustPackages_1_51, rustPackages_1_45
 , rust-cbindgen, nodejs, nasm, fetchpatch
 , gnum4
 , debugBuild ? false
@@ -24,6 +24,7 @@
 , gtk3Support ? true, gtk2, gtk3, wrapGAppsHook
 , waylandSupport ? true, libxkbcommon, libdrm
 , ltoSupport ? (stdenv.isLinux && stdenv.is64bit), overrideCC, buildPackages
+, pgoSupport ? (stdenv.isLinux && stdenv.is64bit)
 , gssSupport ? true, libkrb5
 , pipewireSupport ? waylandSupport && webrtcSupport, pipewire
 
@@ -74,6 +75,7 @@
 assert stdenv.cc.libc or null != null;
 assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "pipewireSupport requires both wayland and webrtc support.";
 assert ltoSupport -> stdenv.isDarwin -> throw "LTO is broken on Darwin (see PR#19312).";
+assert pgoSupport -> !ltoSupport -> throw "PGO requires LTO, and currently supports only Linux 64-bit.";
 
 let
   flag = tf: x: [(if tf then "--enable-${x}" else "--disable-${x}")];
@@ -91,13 +93,17 @@ let
             else "/bin";
 
   # 78 ESR won't build with rustc 1.47
-  inherit (if lib.versionAtLeast ffversion "82" then rustPackages else rustPackages_1_45)
+  inherit (if lib.versionAtLeast ffversion "82" then rustPackages_1_51 else rustPackages_1_45)
     rustc cargo;
 
   # Darwin's stdenv provides the default llvmPackages version, match that since
   # clang LTO on Darwin is broken so the stdenv is not being changed.
-  # Target the LLVM version that rustc -Vv reports it is built with for LTO.
-  # rustPackages_1_45 -> LLVM 10, rustPackages -> LLVM 11
+  # Ensure the LLVM version that rustc -Vv reports is the LLVM version used for
+  # LTO. For PGO to work with Mozilla's generated profile LLVM and rustc need
+  # to match Mozilla's build environments. (i.e., if the compilers in
+  # about:buildconfig in firefox-bin report LLVM 11 and rustc 1.51
+  # try to match those.)
+  # rustPackages_1_45 -> LLVM 10, rustPackages_1_51 -> LLVM 11
   llvmPackages0 =
     /**/ if stdenv.isDarwin
       then buildPackages.llvmPackages
@@ -126,6 +132,20 @@ let
   releaseFlags = if stdenv.is32bit
                  then [ "--disable-release" "--disable-debug-symbols" ]
                  else [ "--enable-release" ];
+
+  pgo = buildStdenv.mkDerivation {
+    pname = "firefox-pgo-data";
+    version = ffversion;
+
+    src = pgodata;
+
+    setSourceRoot = "sourceRoot=$(pwd)";
+
+    installPhase = ''
+      mkdir -p $out
+      install -D -m0644 {en-US.log,merged.profdata} $out
+    '';
+  };
 in
 
 buildStdenv.mkDerivation ({
@@ -294,6 +314,7 @@ buildStdenv.mkDerivation ({
     "--with-system-nspr"
     "--with-system-nss"
   ]
+  ++ lib.optional (!buildStdenv.isx86_32 && !buildStdenv.isAarch32 && !buildStdenv.isAarch64) "--enable-rust-simd"
   ++ lib.optional (buildStdenv.isDarwin) "--disable-xcode-checks"
   ++ lib.optional (!ltoSupport) "--with-clang-path=${llvmPackages.clang}/bin/clang"
   # LTO is done using clang and lld on Linux.
@@ -301,9 +322,15 @@ buildStdenv.mkDerivation ({
   #   https://bugzilla.mozilla.org/show_bug.cgi?id=1538724
   # elf-hack is broken when using clang+lld:
   #   https://bugzilla.mozilla.org/show_bug.cgi?id=1482204
-  ++ lib.optional ltoSupport "--enable-lto"
+  ++ lib.optional (ltoSupport && !pgoSupport) "--enable-lto"
   ++ lib.optional (ltoSupport && (buildStdenv.isAarch32 || buildStdenv.isi686 || buildStdenv.isx86_64)) "--disable-elf-hack"
   ++ lib.optional (ltoSupport && !buildStdenv.isDarwin) "--enable-linker=lld"
+  ++ lib.optionals (pgoSupport) [
+    "--enable-lto=cross"
+    "--enable-profile-use=cross"
+    "--with-pgo-jarlog=${pgo}/en-US.log"
+    "--with-pgo-profile-path=${pgo}/merged.profdata"
+  ]
 
   ++ flag alsaSupport "alsa"
   ++ flag pulseaudioSupport "pulseaudio"
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 01611fd41dda..177b7a2be637 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -2,15 +2,29 @@
 
 let
   common = opts: callPackage (import ./common.nix opts) {};
+
+  fetchPGO = { rev, channel, sha512 }: fetchurl {
+    curlOpts = [ "--location" "--fail" ];
+    url = "https://firefox-ci-tc.services.mozilla.com/api/index/v1/task/gecko.v2.${channel}.revision.${rev}.firefox.linux64-profile/artifacts/public/build/profdata.tar.xz";
+    inherit sha512;
+    passthru = { inherit rev; };
+  };
 in
 
 rec {
   firefox = common rec {
     pname = "firefox";
     ffversion = "89.0.2";
+    rev = "9fcea995d1dabc5a4f4ef3811dc0e6e00d88cbe3";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${ffversion}/source/firefox-${ffversion}.source.tar.xz";
       sha512 = "ffd98ab0887611c5b4aba68346c49a7a31a58150fd8bbae610a4d941c4cff0acef0daaebfbb577787a759b4c1ef3c1199f02681148612f4f5b709983e07e0ccb";
+      passthru = { inherit rev; };
+    };
+    pgodata = fetchPGO {
+      inherit rev;
+      channel = "mozilla-release";
+      sha512 = "f5da4555cf37ad92e03c72c90b42e3a3d59039ec0785019af335c1573c42a6e7f547e163a1a37244d6214d7e57530a51e557718638d0ed1075a73ea0b6a3f972";
     };
 
     meta = {
@@ -33,9 +47,16 @@ rec {
   firefox-esr-78 = common rec {
     pname = "firefox-esr";
     ffversion = "78.11.0esr";
+    rev = "01d6500ecb254baea73ebad2fb3d29f182046952";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${ffversion}/source/firefox-${ffversion}.source.tar.xz";
       sha512 = "d02fc2eda587155b1c54ca12a6c5cde220a29f41f154f1c9b71ae8f966d8cc9439201a5b241e03fc0795b74e2479f7aa5d6b69f70b7639432e5382f321f7a6f4";
+      passthru = { inherit rev; };
+    };
+    pgodata = fetchPGO {
+      inherit rev;
+      channel = "mozilla-esr78";
+      sha512 = "fa88abb045de1f9fc8d40376f259eefcf8bb827d5a90fc6777421dedff9037962671a867a4b8779993e2f801343544e2fb0706b21ef0c9ba8ebd910a94057e7b";
     };
 
     meta = {
diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
index bbfd17d1fea8..7a6b8be71791 100644
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ b/pkgs/applications/networking/browsers/firefox/update.nix
@@ -5,6 +5,8 @@
 , coreutils
 , gnused
 , gnugrep
+, gnutar
+, xz
 , curl
 , gnupg
 , attrPath
@@ -16,7 +18,7 @@
 
 writeScript "update-${attrPath}" ''
   #!${runtimeShell}
-  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnugrep gnupg gnused xidel ]}
+  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnugrep gnupg gnused gnutar xidel xz ]}
 
   set -eux
   HOME=`mktemp -d`
@@ -43,5 +45,11 @@ writeScript "update-${attrPath}" ''
 
   hash=$(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o)
 
-  update-source-version ${attrPath} "$version" "$hash" "" --version-key=${versionKey}
+  # Obtain revision of release
+  curl --silent --show-error -o "$HOME"/source.tar.xz "$url$version/source/firefox-$version.source.tar.xz"
+  mkdir -p "$HOME"/source
+  tar xf "$HOME"/source.tar.xz -C "$HOME"/source
+  revision=$(tail -1 "$HOME"/source/firefox-*/sourcestamp.txt | sed s#.*rev/##g)
+
+  update-source-version ${attrPath} "$version" "$hash" "" --version-key=${versionKey} --rev=$revision
 ''
