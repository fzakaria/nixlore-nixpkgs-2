From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] bsd side
Date: Tue, 12 Sep 2023 18:29:16 +0000
Message-ID: <254801.patch.e5f19fb2cb02@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/e5f19fb2cb021d62eb3693700d9a0b9635720e82
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/rsync/default.nix         |  4 +++
 .../version-management/git/default.nix        |  7 +++--
 pkgs/by-name/cm/cmake/package.nix             |  4 ++-
 pkgs/data/misc/cacert/default.nix             |  4 +--
 pkgs/os-specific/bsd/freebsd/boot-install.nix | 30 +++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/cp.nix           |  1 -
 pkgs/os-specific/bsd/freebsd/default.nix      |  8 +++--
 pkgs/os-specific/bsd/freebsd/include.nix      |  7 +++--
 pkgs/os-specific/bsd/freebsd/install.nix      |  1 -
 pkgs/os-specific/bsd/freebsd/libkvm.nix       |  4 +++
 .../bsd/freebsd/make-derivation.nix           |  2 +-
 pkgs/stdenv/freebsd/default.nix               | 30 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  1 +
 13 files changed, 88 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/boot-install.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libkvm.nix

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 1baf1c40eb14..1387da34b897 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -52,6 +52,10 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
     # fix `multiversioning needs 'ifunc' which is not supported on this target` error
     "--disable-roll-simd"
+  ] ++ lib.optionals (!enableZstd) [
+    "--disable-zstd"
+  ] ++ lib.optionals (!enableXXHash) [
+    "--disable-xxhash"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 24eb5c15f5e6..6694a132d198 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -1,6 +1,6 @@
 { fetchurl, lib, stdenv, buildPackages
 , curl, openssl, zlib, expat, perlPackages, python3, gettext, cpio
-, gnugrep, gnused, gawk, coreutils # needed at runtime by git-filter-branch etc
+, gnugrep, gnused, gawk, coreutils, findutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
 , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
 , libxslt, tcl, tk, makeWrapper, libiconv
@@ -78,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ gettext perlPackages.perl makeWrapper pkg-config ]
     ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
-  buildInputs = [ curl openssl zlib expat cpio libiconv bash ]
+  buildInputs = lib.optionals doInstallCheck [ findutils ]
+    ++ [ curl openssl zlib expat cpio libiconv bash ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
     ++ lib.optionals guiSupport [tcl tk]
     ++ lib.optionals withpcre2 [ pcre2 ]
@@ -89,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
               + lib.optionalString (stdenv.isFreeBSD) "-lthr";
 
+  NUMBER_OF_PROCESSORS = 1;
+
   configureFlags = [
     "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
   ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 51db582b68f2..4f54c6c99397 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -29,6 +29,7 @@
 , buildDocs ? !(isMinimalBuild || (uiToolkits == []))
 , darwin
 , libsForQt5
+, freebsd
 }:
 
 let
@@ -96,7 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional useOpenSSL openssl
   ++ lib.optional cursesUI ncurses
   ++ lib.optional qt5UI qtbase
-  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration;
+  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration
+  ++ lib.optional stdenv.isFreeBSD freebsd.libkvm;
 
   propagatedBuildInputs = lib.optional stdenv.isDarwin ps;
 
diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
index 30f2ee38c72f..fc062bec4d06 100644
--- a/pkgs/data/misc/cacert/default.nix
+++ b/pkgs/data/misc/cacert/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , writeText
 , fetchFromGitHub
-, buildcatrust
+, buildcatrust-minimal
 , blacklist ? []
 , extraCertificateFiles ? []
 , extraCertificateStrings ? []
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "unbundled" "p11kit" ];
 
-  nativeBuildInputs = [ buildcatrust ];
+  nativeBuildInputs = [ buildcatrust-minimal ];
 
   buildPhase = ''
     mkdir unbundled
diff --git a/pkgs/os-specific/bsd/freebsd/boot-install.nix b/pkgs/os-specific/bsd/freebsd/boot-install.nix
new file mode 100644
index 000000000000..40d77229fa04
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/boot-install.nix
@@ -0,0 +1,30 @@
+{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd, ... }:
+let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
+  @out@/bin/xinstall "''${args[@]}"
+''); in mkDerivation {
+  pname = "xinstall-minimal";
+  path = "usr.bin/xinstall";
+  extraPaths = [ mtree.path ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
+    buildPackages.libmd
+    #buildFreebsd.libnetbsd
+  ];
+  skipIncludesPhase = true;
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd];  # TODO: WHAT is up with pkgs.libmd and libnetbsd
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_WERROR=no"
+    "TESTSDIR=${builtins.placeholder "test"}"
+  ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $BSDSRDIR/usr.bin/xinstall/install $out/bin/xinstall
+    cp ${binstall} $out/bin/binstall
+    chmod +x $out/bin/binstall
+    substituteInPlace $out/bin/binstall --subst-var out
+    ln -s ./binstall $out/bin/install
+  '';
+  outputs = [ "out" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/cp.nix b/pkgs/os-specific/bsd/freebsd/cp.nix
index f771d9164aa7..5cac88219c51 100644
--- a/pkgs/os-specific/bsd/freebsd/cp.nix
+++ b/pkgs/os-specific/bsd/freebsd/cp.nix
@@ -1,7 +1,6 @@
 { mkDerivation, ...}:
 mkDerivation {
   path = "bin/cp";
-  NIX_DEBUG = 1;
 
   extraPaths = [
     "sys"
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 60cb3e578889..e0d5290294ff 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -43,6 +43,7 @@ lib.makeScope newScope (self: with self; {
   libmd = callPackage ../../../development/libraries/libmd {};
   cp = callPackage ./cp.nix {};
   utils = callPackage ./utils.nix ee;
+  libkvm = callPackage ./libkvm.nix {};
 
   include = callPackage ./include.nix {};
   csu = callPackage ./csu.nix {};
@@ -52,7 +53,8 @@ lib.makeScope newScope (self: with self; {
 
   # Wrap NetBSD's install
   install-wrapper = builtins.readFile ./install-wrapper.sh;
-  boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
-    ${buildPackages.netbsd.install}/bin/xinstall "''${args[@]}"
-  '');
+  #boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
+  #  ${buildPackages.netbsd.install}/bin/xinstall "''${args[@]}"
+  #'');
+  boot-install = callPackage ./boot-install.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
index 7d355af34ef6..b9540c7d6cc0 100644
--- a/pkgs/os-specific/bsd/freebsd/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, pkgsBuildBuild, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, mtree, pkgsBuildBuild, ... }:
 mkDerivation {
   isStatic = true;
   inherit hostVersion;
@@ -14,10 +14,11 @@ mkDerivation {
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
     buildFreebsd.makeMinimal
     buildFreebsd.install
-    buildPackages.mandoc buildPackages.groff pkgsBuildBuild.rsync /*nbperf*/ buildFreebsd.rpcgen
+    buildPackages.mandoc buildPackages.groff /*nbperf*/ buildFreebsd.rpcgen
 
     # HACK use NetBSD's for now
-    buildPackages.netbsd.mtree
+    #buildPackages.netbsd.mtree
+    mtree
   ];
 
   patches = [
diff --git a/pkgs/os-specific/bsd/freebsd/install.nix b/pkgs/os-specific/bsd/freebsd/install.nix
index 98d601827b52..db19ccac5b61 100644
--- a/pkgs/os-specific/bsd/freebsd/install.nix
+++ b/pkgs/os-specific/bsd/freebsd/install.nix
@@ -27,5 +27,4 @@ let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
     ln -s ./binstall $out/bin/install
   '';
   outputs = [ "out" "man" "test" ];
-  NIX_DEBUG=1;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libkvm.nix b/pkgs/os-specific/bsd/freebsd/libkvm.nix
new file mode 100644
index 000000000000..db195df18cc2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libkvm.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libkvm";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index ad4f7b589932..18799e514897 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -12,7 +12,7 @@ in stdenv'.mkDerivation (rec {
   pname = "${attrs.pname or (baseNameOf attrs.path)}";
   version = hostVersion;
   src = runCommand "${pname}-filtered-src" {
-    nativeBuildInputs = [ pkgsBuildBuild.rsync ];
+    nativeBuildInputs = [ (pkgsBuildBuild.rsync.override { enableZstd = false; enableXXHash = false; }) ];
   } ''
     for p in ${lib.concatStringsSep " " ([ attrs.path ] ++ attrs.extraPaths or [])}; do
       set -x
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index e24cda40622f..5a32121522dc 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -112,8 +112,9 @@ in
         #bash = bootstrap-tools;
         freebsd = super.freebsd.overrideScope (self': super': {
           boot-install = bootstrap-tools;
-          #curl = bootstrap-tools;
+          install = bootstrap-tools;
         });
+        curl = bootstrap-tools;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -130,6 +131,33 @@ in
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.findutils prevStage.bootstrap-tools];
+      shell = "${prevStage.bootstrap-tools}/bin/bash";
+      fetchurlBoot = prevStage.fetchurl;
+      extraNativeBuildInputs = [./unpack-source.sh];
+      cc = prevStage.stdenv.cc;
+      overrides = self: super: {
+        fetchurl = prevStage.fetchurl;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          boot-install = prevStage.coreutils;
+        });
+        curl = prevStage.bootstrap-tools;
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
+  })
+
+  (prevStage: rec {
+    inherit config overlays;
+    stdenv = import ../generic {
+      inherit config;
+      name = "stdenv-freebsd-boot-2";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
       initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz prevStage.freebsd.cp];
       shell = prevStage.bash;
       fetchurlBoot = prevStage.fetchurl;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c2551aa514b..871468636273 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -745,6 +745,7 @@ with pkgs;
   inspec = callPackage ../tools/misc/inspec { };
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
+  buildcatrust-minimal = with python3Minimal.pkgs; toPythonApplication buildcatrust;
 
   probe-rs = callPackage ../development/tools/rust/probe-rs {
     inherit (darwin.apple_sdk.frameworks) AppKit;
