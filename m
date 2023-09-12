From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] adjust build flags and add a bunch of scorched-earth dependency-chain-breaking
Date: Tue, 12 Sep 2023 18:29:46 +0000
Message-ID: <254801.patch.373d42d1df0d@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/373d42d1df0dea7617eb5cf27ef1e8e43f6aac52
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git/default.nix        |  4 +--
 .../rust/build-rust-package/default.nix       |  5 ++-
 .../compilers/gcc/common/builder.nix          |  8 +++++
 .../compilers/gcc/common/configure-flags.nix  |  7 +++-
 .../compilers/gcc/common/dependencies.nix     |  2 +-
 pkgs/development/compilers/rust/binary.nix    |  4 +--
 pkgs/development/compilers/rust/cargo.nix     |  2 --
 pkgs/os-specific/bsd/freebsd/libc.nix         |  5 +++
 pkgs/stdenv/freebsd/always-patchelf.sh        |  5 +++
 pkgs/stdenv/freebsd/default.nix               | 33 ++++++++++---------
 pkgs/tools/package-management/nix/default.nix |  3 ++
 11 files changed, 53 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/stdenv/freebsd/always-patchelf.sh

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index d12aac255f5c..366849fada99 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -3,7 +3,7 @@
 , gnugrep, gnused, gawk, coreutils, findutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
 , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
-, libxslt, tcl, tk, makeWrapper, libiconv, iconv
+, libxslt, tcl, tk, makeWrapper, libiconvReal
 , svnSupport ? false, subversionClient, perlLibs, smtpPerlLibs
 , perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform
 , nlsSupport ? true
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
   buildInputs = lib.optionals doInstallCheck [ findutils ]
-    ++ [ curl openssl zlib expat cpio libiconv iconv bash ]
+    ++ [ curl openssl zlib expat cpio libiconvReal (lib.getBin libiconvReal) bash ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
     ++ lib.optionals guiSupport [tcl tk]
     ++ lib.optionals withpcre2 [ pcre2 ]
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index cf2ddbd084b8..fe14c9797c56 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -14,6 +14,7 @@
 , rustc
 , libiconv
 , windows
+, freebsd
 }:
 
 { name ? "${args.pname}-${args.version}"
@@ -127,7 +128,9 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   buildInputs = buildInputs
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ]
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat ])
+  ;
 
   patches = cargoPatches ++ patches;
 
diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 80cb1bebe1c8..49949b1c24e6 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , enableMultilib
+, buildPackages
 }:
 
 let
@@ -285,5 +286,12 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
             ln -sf "$man_prefix"gcc.1 "$i"
         fi
     done
+  ''
+  # HACK: this is an extremely scorched-earth solution to a very strange problem
+  # references to the previous gcc seem to be retained in ALL shared objects
+  # not sure why this rpath is being included
+  + lib.optionalString (stdenv.isFreeBSD && /* TODO(@rhelmot) */ (stdenv.name == "stdenv-freebsd" || stdenv.name == "stdenv-freebsd-boot-1")) ''
+    PARENT_CC_HASH="$(echo "${lib.getLib stdenv.cc.cc}" | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
+    sed -i -e "s|$PARENT_CC_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
   '';
 }))
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 05d68a154d02..b6d08067a3e0 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -156,7 +156,6 @@ let
 
       (lib.enableFeature enableLTO "lto")
       "--disable-libstdcxx-pch"
-      "--without-included-gettext"
       "--with-system-zlib"
       "--enable-static"
       "--enable-languages=${
@@ -175,6 +174,12 @@ let
           )
       }"
     ]
+    ++ (if stdenv.hostPlatform.isFreeBSD then [
+      # break the gcc -> libintl -> gcc cycle
+      "--with-included-gettext"
+    ] else [
+      "--without-included-gettext"
+    ])
 
     ++ (if (enableMultilib || targetPlatform.isAvr)
       then ["--enable-multilib" "--disable-libquadmath"]
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index 7c46fd1dcfc7..2e408ff67f13 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -46,8 +46,8 @@ in
   nativeBuildInputs = [
     texinfo
     which
-    gettext
   ]
+  ++ optionals (!stdenv.hostPlatform.isFreeBSD) [ gettext ]
   ++ optionals (perl != null) [ perl ]
   ++ optionals javaAwtGtk [ pkg-config ]
   ++ optionals (with stdenv.targetPlatform; isVc4 || isRedox && flex != null) [ flex ]
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 9b3e63488f7f..53a5b02c1e50 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib, freebsd
+{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib, freebsd, libcxx
 , autoPatchelfHook, gcc
 , version
 , src
@@ -37,7 +37,7 @@ rec {
     buildInputs = [ bash ]
       ++ lib.optionals (!stdenv.isDarwin) [ gcc.cc.lib zlib ]
       # the binaries seem to link against versioned symbols in libcxxrt that are only present when built from the freebsd source tree
-      ++ lib.optionals stdenv.isFreeBSD [ freebsd.libcxxrt ]
+      ++ lib.optionals stdenv.isFreeBSD [ freebsd.libcxxrt libcxx ]
       ++ lib.optional stdenv.isDarwin Security;
 
     postPatch = ''
diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 93ca52ad1700..6331fb55d149 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -71,8 +71,6 @@ rustPlatform.buildRustPackage.override {
   ];
   buildInputs = [ file curl python3 openssl zlib ]
     ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ]
-    # TODO(@rhelmot) should these be made propagated build inputs? what about libcxx?
-    ++ lib.optionals stdenv.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat ])
   ;
 
   # cargo uses git-rs which is made for a version of libgit2 from recent master that
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 982795f009f6..2670e12b9b2b 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -189,6 +189,11 @@ mkDerivation rec {
     make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
   '';
 
+  # libc should not be allowed to refer to anything other than itself
+  postFixup = ''
+    find $out -type f | xargs -n1 ${buildPackages.patchelf}/bin/patchelf --shrink-rpath --allowed-rpath-prefixes $out || true
+  '';
+
 
   meta.platforms = lib.platforms.freebsd;
 
diff --git a/pkgs/stdenv/freebsd/always-patchelf.sh b/pkgs/stdenv/freebsd/always-patchelf.sh
new file mode 100644
index 000000000000..022c4af719a1
--- /dev/null
+++ b/pkgs/stdenv/freebsd/always-patchelf.sh
@@ -0,0 +1,5 @@
+fixupOutputHooks+=(_FreeBSDPatchelfShrink)
+
+_FreeBSDPatchelfShrink() {
+    find $prefix -type f | xargs -n1 patchelf --shrink-rpath &>/dev/null || true
+}
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index bcc19084c0b3..55d444a556b8 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -5,31 +5,31 @@
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
   all-bootstrap-urls-table = {
-    # These bootstrap hashes generated by compiling from nixpkgs df7498c5f34bd999cb08accdd8dd4fa921bcd180 on x86_64-linux
+    # These bootstrap hashes generated by compiling from nixpkgs ed8bca1f542d4349485e5243be75b76988a6c6fe on x86_64-linux
     x86_64-freebsd14 = {
       bash = {
-        url = "http://192.168.86.42:8000/9li4vg7xk01dk5a2zh67s435ka79xv6h-x86_64-freebsd14-bash";
-        hash = "sha256-nFXwIT7iO4XHqE2E03d3Vgaxe9+NsDR8j8aHIRShqZo=";
+        url = "http://192.168.86.42:8000/888g1584wa2wdj77bpwyjabdhfm21rry-x86_64-freebsd14-bash";
+        hash = "sha256-gV4bmb1pOcw4E1qoPVe6Uo6OvlhGwPum9olGlmsv+tg=";
       };
       mkdir = {
-        url = "http://192.168.86.42:8000/gzg8fk850l743dykwpbnrj5klpilvi25-x86_64-freebsd14-mkdir";
+        url = "http://192.168.86.42:8000/vxsim6rm96zjprxnlq5zm1mhxd9c27yw-x86_64-freebsd14-mkdir";
         hash = "sha256-rPNJ8R4EgyXsdsgxUKg05JbtoWrsd+3Txlhn2fiyan4=";
       };
       tar = {
-        url = "http://192.168.86.42:8000/jqmr27sj2qj2l17c2vmq5p2kvib4mv4p-x86_64-freebsd14-tar";
-        hash = "sha256-LJTIBJUmv6ufvST2u+7CxPFdCMFQk9pogRlv77cP/ns=";
+        url = "http://192.168.86.42:8000/q73xk9hh4kqcvgcjq8mynq574gg98ja9-x86_64-freebsd14-tar";
+        hash = "sha256-11fIbBFzAg0UoK0DQDgB+LPF91KndWsc6xbkjWwINlg=";
       };
       unxz = {
-        url = "http://192.168.86.42:8000/3cyzfxgjvr0n60dswx6mr76cp8k3kmni-x86_64-freebsd14-unxz";
+        url = "http://192.168.86.42:8000/n03c6y5rqanx3i35mx7fh3hkzq1ir530-x86_64-freebsd14-unxz";
         hash = "sha256-GSwqOktp0RzYT6bWozpSXzKyV1+81jw2L6MpoAgn8TY=";
       };
       chmod = {
-        url = "http://192.168.86.42:8000/i6bpz71am07j8z6a4lkgs2fd0j6y58kn-x86_64-freebsd14-chmod";
+        url = "http://192.168.86.42:8000/i3mh8r7xdzkibfnh7gqqh6p85g4ysz57-x86_64-freebsd14-chmod";
         hash = "sha256-iBdzCXKU+03MfOA75ASrXOD3arPtQnvKqsdCf32oKxk=";
       };
       bootstrapFiles = {
-        url = "http://192.168.86.42:8000/ch77w3l3k7bzarq59nah4frn57dp1zzf-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-pp+tFOOMns8GPhHL2EGFKpPrT/ngBi/2PTFXYB5q9tI=";
+        url = "http://192.168.86.42:8000/0p9nv3wm03mp3y1szx2i8vakg6gyzj30-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-axRKOGN53Y51cK2UaGy4cMww3whFnzPFSTi3+4WMGjI=";
       };
     };
   };
@@ -129,14 +129,14 @@ in
 
     stdenv = import ../generic {
       inherit config;
-      name = "freebsd-boot-0-stdenv";
+      name = "stdenv-freebsd-boot-0";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
       initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2 bsdcp];
       shell = "${bash}/bin/bash";
       fetchurlBoot = fetchurl;
-      extraNativeBuildInputs = [./unpack-source.sh];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh];
       cc = import ../../build-support/cc-wrapper ({
         inherit lib;
         name = "freebsd-boot-0-cc";
@@ -205,13 +205,13 @@ in
       hostPlatform = localSystem;
       targetPlatform = localSystem;
       initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
-      extraNativeBuildInputs = [./unpack-source.sh];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh];
       shell = "${prevStage.bash}/bin/bash";
       cc = import ../../build-support/cc-wrapper ({
         inherit lib stdenvNoCC;
         name = "freebsd-boot-1-cc";
         nixSupport = {
-          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
+          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib"];# "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
         };
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils;
@@ -233,6 +233,7 @@ in
       });
       overrides = self: super: {
         curl = prevStage.curlReal;
+        curlReal = super.curl;
         bash = prevStage.bash;
         gitMinimal = prevStage.gitMinimal;
         freebsd = super.freebsd.overrideScope (self: super: {
@@ -275,7 +276,7 @@ in
       hostPlatform = localSystem;
       targetPlatform = localSystem;
       initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
-      extraNativeBuildInputs = [./unpack-source.sh];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh];
       shell = "${prevStage.bash}/bin/bash";
       cc = import ../../build-support/cc-wrapper ({
         inherit lib stdenvNoCC;
@@ -306,7 +307,7 @@ in
       });
       overrides = self: super: {
         curl = prevStage.curl;
-        iconv = prevStage.iconv;
+        #curl = prevStage.curlReal;
         cacert = prevStage.cacert;
         inherit (prevStage) fetchurl;
         libcxxabi = self.llvmPackages_16.libcxxabi;
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6a1e12d03dd5..1016d0783e94 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -237,6 +237,9 @@ in lib.makeExtensible (self: ({
     hash = "sha256-WNmifcTsN9aG1ONkv+l2BC4sHZZxtNKy0keqBHXXQ7w=";
     patches = [
       patch-rapidcheck-shared
+    ] ++ lib.optionals aws-sdk-cpp.stdenv.hostPlatform.isFreeBSD [
+      ./patches/FreeBSD-tests-restricted.sh.patch
+      ./patches/FreeBSD-configure.ac.patch
     ];
   };
 
