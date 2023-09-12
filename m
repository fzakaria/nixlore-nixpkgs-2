From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] bsd: Scorched earth on bootstrap patching
Date: Tue, 12 Sep 2023 18:29:21 +0000
Message-ID: <254801.patch.2ac6171febb9@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/2ac6171febb9dd742917c85672451cba0c7f4961
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git/default.nix        |   4 +-
 pkgs/stdenv/freebsd/default.nix               | 145 +++++++++---------
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh |  23 +++
 3 files changed, 98 insertions(+), 74 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 6694a132d198..d12aac255f5c 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -3,7 +3,7 @@
 , gnugrep, gnused, gawk, coreutils, findutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
 , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
-, libxslt, tcl, tk, makeWrapper, libiconv
+, libxslt, tcl, tk, makeWrapper, libiconv, iconv
 , svnSupport ? false, subversionClient, perlLibs, smtpPerlLibs
 , perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform
 , nlsSupport ? true
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
   buildInputs = lib.optionals doInstallCheck [ findutils ]
-    ++ [ curl openssl zlib expat cpio libiconv bash ]
+    ++ [ curl openssl zlib expat cpio libiconv iconv bash ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
     ++ lib.optionals guiSupport [tcl tk]
     ++ lib.optionals withpcre2 [ pcre2 ]
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 918e9a19a225..f05857bc07e3 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -40,6 +40,7 @@ in
   ({}: let
     bootstrap-tools = (derivation {
       name = "bootstrap-tools";
+      pname = "bootstrap-tools";
       builder = all-bootstrap-files.bash;
       args = [ ./unpack-bootstrap-files.sh ];
       inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
@@ -123,77 +124,77 @@ in
     };
   in { inherit config overlays stdenv; })
 
-  (prevStage: rec {
-    inherit config overlays;
-    stdenv = import ../generic {
-      inherit config;
-      name = "stdenv-freebsd-boot-1";
-      buildPlatform = localSystem;
-      hostPlatform = localSystem;
-      targetPlatform = localSystem;
-      initialPath = [ prevStage.coreutils prevStage.findutils prevStage.bootstrap-tools];
-      shell = "${prevStage.bootstrap-tools}/bin/bash";
-      fetchurlBoot = prevStage.fetchurl;
-      extraNativeBuildInputs = [./unpack-source.sh];
-      cc = prevStage.stdenv.cc;
-      overrides = self: super: {
-        fetchurl = prevStage.fetchurl;
-        freebsd = super.freebsd.overrideScope (self': super': {
-          boot-install = prevStage.coreutils;
-        });
-        curl = prevStage.bootstrap-tools;
-      };
-      preHook = ''
-          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-        '';
-    };
-  })
+  #(prevStage: rec {
+  #  inherit config overlays;
+  #  stdenv = import ../generic {
+  #    inherit config;
+  #    name = "stdenv-freebsd-boot-1";
+  #    buildPlatform = localSystem;
+  #    hostPlatform = localSystem;
+  #    targetPlatform = localSystem;
+  #    initialPath = [ prevStage.coreutils prevStage.findutils prevStage.bootstrap-tools];
+  #    shell = "${prevStage.bootstrap-tools}/bin/bash";
+  #    fetchurlBoot = prevStage.fetchurl;
+  #    extraNativeBuildInputs = [./unpack-source.sh];
+  #    cc = prevStage.stdenv.cc;
+  #    overrides = self: super: {
+  #      fetchurl = prevStage.fetchurl;
+  #      freebsd = super.freebsd.overrideScope (self': super': {
+  #        boot-install = prevStage.coreutils;
+  #      });
+  #      curl = prevStage.bootstrap-tools;
+  #    };
+  #    preHook = ''
+  #        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+  #        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+  #      '';
+  #  };
+  #})
 
-  (prevStage: rec {
-    inherit config overlays;
-    stdenv = import ../generic {
-      inherit config;
-      name = "stdenv-freebsd-boot-2";
-      buildPlatform = localSystem;
-      hostPlatform = localSystem;
-      targetPlatform = localSystem;
-      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz prevStage.freebsd.cp];
-      shell = prevStage.bash;
-      fetchurlBoot = prevStage.fetchurl;
-      cc = import ../../build-support/cc-wrapper ({
-        inherit lib;
-        name = "stdenv-freebsd-boot-1-cc";
-        stdenvNoCC = prevStage.stdenv;
-        inherit (prevStage.freebsd) libc;
-        inherit (prevStage) gnugrep coreutils;
-        propagateDoc = false;
-        nativeTools = false;
-        nativeLibc = false;
-        cc = prevStage.gcc-unwrapped;
-        bintools = import ../../build-support/bintools-wrapper {
-          inherit lib;
-          stdenvNoCC = prevStage.stdenv;
-          name = "bootstrap-tools-bintools-wrapper";
-          inherit (prevStage.freebsd) libc;
-          inherit (prevStage) gnugrep coreutils;
-          bintools = prevStage.bintools-unwrapped;
-          propagateDoc = false;
-          nativeTools = false;
-          nativeLibc = false;
-        };
-      });
-      overrides = self: super: {
-        fetchurl = prevStage.fetchurl;
-        freebsd = super.freebsd.overrideScope (self': super': {
-          boot-install = prevStage.coreutils;
-          #curl = bootstrap-tools;
-        });
-      };
-      preHook = ''
-          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-        '';
-    };
-  })
+  #(prevStage: rec {
+  #  inherit config overlays;
+  #  stdenv = import ../generic {
+  #    inherit config;
+  #    name = "stdenv-freebsd-boot-2";
+  #    buildPlatform = localSystem;
+  #    hostPlatform = localSystem;
+  #    targetPlatform = localSystem;
+  #    initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz prevStage.freebsd.cp];
+  #    shell = prevStage.bash;
+  #    fetchurlBoot = prevStage.fetchurl;
+  #    cc = import ../../build-support/cc-wrapper ({
+  #      inherit lib;
+  #      name = "stdenv-freebsd-boot-1-cc";
+  #      stdenvNoCC = prevStage.stdenv;
+  #      inherit (prevStage.freebsd) libc;
+  #      inherit (prevStage) gnugrep coreutils;
+  #      propagateDoc = false;
+  #      nativeTools = false;
+  #      nativeLibc = false;
+  #      cc = prevStage.gcc-unwrapped;
+  #      bintools = import ../../build-support/bintools-wrapper {
+  #        inherit lib;
+  #        stdenvNoCC = prevStage.stdenv;
+  #        name = "bootstrap-tools-bintools-wrapper";
+  #        inherit (prevStage.freebsd) libc;
+  #        inherit (prevStage) gnugrep coreutils;
+  #        bintools = prevStage.bintools-unwrapped;
+  #        propagateDoc = false;
+  #        nativeTools = false;
+  #        nativeLibc = false;
+  #      };
+  #    });
+  #    overrides = self: super: {
+  #      fetchurl = prevStage.fetchurl;
+  #      freebsd = super.freebsd.overrideScope (self': super': {
+  #        boot-install = prevStage.coreutils;
+  #        #curl = bootstrap-tools;
+  #      });
+  #    };
+  #    preHook = ''
+  #        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+  #        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+  #      '';
+  #  };
+  #})
 ]
diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
index da203dcd77f9..f8dfd368d570 100644
--- a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
+++ b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
@@ -13,4 +13,27 @@ for f in $($out/bin/find $out -type f); do
 done
 $out/bin/cp $mkdir $tar $unxz $out/bin
 $out/bin/cp $builder $out/bin/bash
+# scorched earth
+for f in $(find $out -type f); do
+    while true; do
+        BADMAN="$(strings $f | grep -o '/nix/store/.*' | grep -v "$out" | head -n1)"
+        if [ -z "$BADMAN" ]; then
+            break
+        fi
+        echo scorch $f
+        SUFFIX="$(echo "$BADMAN" | cut -d/ -f5-)"
+        GOODMAN="$out/$SUFFIX"
+        if [ ${#GOODMAN} -gt ${#BADMAN} ]; then
+            echo "Can't patch $f: $BADMAN too short"
+            break
+        fi
+        while ! [ ${#GOODMAN} -eq ${#BADMAN} ]; do
+            GOODMAN="/$GOODMAN"
+        done
+        if ! sed -E -i -e "s@$BADMAN@$GOODMAN@g" $f; then
+            echo "Can't patch $f: sed failed"
+            break
+        fi
+    done
+done
 echo $out
