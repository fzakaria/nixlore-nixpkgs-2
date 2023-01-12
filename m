From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] https://github.com/NixOS/nixpkgs/pull/208685#pullrequestreview-1245851754
Date: Thu, 12 Jan 2023 19:47:32 +0000
Message-ID: <210416.patch.5b0d8e8b16c2@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/5b0d8e8b16c2a39f02b2d2edc96b9552fb1234d7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/ath9k/default.nix          | 83 ++++++++++++-------
 .../ath9k/urls-and-hashes-2022-05-22.nix      | 26 ++++++
 .../urls-and-hashes-unstable-2022-05-22.nix   | 26 ------
 3 files changed, 77 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 619b71671c06..b82b62ff5f03 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -9,21 +9,8 @@
 , enableUnstable ? false
 }:
 
+let common =
 stdenv.mkDerivation (finalAttrs: {
-  pname = "ath9k-htc-blobless-firmware";
-  version = if enableUnstable then "unstable-2022-05-22" else "1.4.0";
-
-  src = fetchFromGitHub ({
-    owner = "qca";
-    repo = "open-ath9k-htc-firmware";
-  } // (if enableUnstable then {
-    rev = "d856466a068afe4069335257c0d28295ff777d92";
-    hash = "sha256-9OE6qYGABeXjf1r/Depd+811EJ2e8I0Ni5ePHSOh9G4=";
-  } else {
-    rev = finalAttrs.version;
-    hash = "sha256-Q/A0ryIC5E1pt2Sh7o79gxHbe4OgdlrwflOWtxWSS5o=";
-  }));
-
   postPatch = ''
     patchShebangs target_firmware/firmware-crc.pl
   '';
@@ -67,11 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = writeScript "${finalAttrs.pname}-${finalAttrs.version}-updateScript" ''
-      nix-shell '<nixpkgs>' -A ${finalAttrs.pname}${lib.optionalString enableUnstable "-unstable"}.passthru.update \
+      nix-shell '<nixpkgs>' -A ${finalAttrs.pname}.passthru.update \
       > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-${finalAttrs.version}.nix
     '';
-    update = stdenv.mkDerivation {
+    update = stdenv.mkDerivation (finalAttrs: {
       name = "${finalAttrs.pname}-${finalAttrs.version}-update";
+      extraHashes = "";
       shellHook = ''
         echo 'rec {'
         echo '  BASEDIR = "$NIX_BUILD_TOP";'
@@ -80,24 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
           | sed 's_\([^ ]*\) = \(.*\)_  \1 = "\2\";_' \
           | tr \( \{ \
           | tr \) \}
-      ''
-      # sha256 checksums were not added to upstream's Makefile until
-      # after the 1.4.0 release.  The following line is needed for
-      # the `enableUnstable==false` build but not for the
-      # `enableUnstable==true` build.  We can remove the lines below
-      # as soon as `enableUnstable==false` points to a version
-      # greater than 1.4.0.
-      + lib.optionalString (finalAttrs.version == "1.4.0") ''
-        echo 'GCC_SUM = "sha256-kuYcbcOgpEnmLXKjgYX9pVAWioZwLeoHEl69PsOZYoI=";'
-        echo 'MPFR_SUM = "sha256-e2bD8T3IOF8IJkyAWFPz4aju2rgHHVgvPmYZccms1f0=";'
-        echo 'MPC_SUM = "sha256-7VqBXP6lJdx3jfDLN0aLnBtVSq8w2TKLFDHKcFt0AP8=";'
-        echo 'GMP_SUM = "sha256-H1iKrMxBu5rtlG+f44Uhwm2LKQ0APF34B/ZWkPKq3sk=";'
-        echo 'BINUTILS_SUM = "sha256-KrLlsD4IbRLGKV+DGtrUaz4UEKOiNJM6Lo+sZssuehk=";'
-      '' + ''
+      '' + finalAttrs.extraHashes + ''
         echo '}'
         exit
       '';
-    };
+    });
   };
 
   meta = {
@@ -148,4 +123,48 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/qca/open-ath9k-htc-firmware";
     changelog = "https://github.com/qca/open-ath9k-htc-firmware/tags";
   };
-})
+});
+
+  stable =
+    let version = "1.4.0"; in
+    common.overrideAttrs(prevAttrs: {
+      pname = "ath9k-htc-blobless-firmware";
+      inherit version;
+      src = fetchFromGitHub {
+        owner = "qca";
+        repo = "open-ath9k-htc-firmware";
+        rev = version;
+        hash = "sha256-Q/A0ryIC5E1pt2Sh7o79gxHbe4OgdlrwflOWtxWSS5o=";
+      };
+      passthru.update = prevAttrs.passthru.update.overrideAttrs(prevAttrs: {
+        # sha256 checksums were not added to upstream's Makefile until
+        # after the 1.4.0 release.  The following line is needed for
+        # the `enableUnstable==false` build but not for the
+        # `enableUnstable==true` build.  We can remove the lines below
+        # as soon as `enableUnstable==false` points to a version
+        # greater than 1.4.0.
+        extraHashes = ''
+        echo 'GCC_SUM = "sha256-kuYcbcOgpEnmLXKjgYX9pVAWioZwLeoHEl69PsOZYoI=";'
+        echo 'MPFR_SUM = "sha256-e2bD8T3IOF8IJkyAWFPz4aju2rgHHVgvPmYZccms1f0=";'
+        echo 'MPC_SUM = "sha256-7VqBXP6lJdx3jfDLN0aLnBtVSq8w2TKLFDHKcFt0AP8=";'
+        echo 'GMP_SUM = "sha256-H1iKrMxBu5rtlG+f44Uhwm2LKQ0APF34B/ZWkPKq3sk=";'
+        echo 'BINUTILS_SUM = "sha256-KrLlsD4IbRLGKV+DGtrUaz4UEKOiNJM6Lo+sZssuehk=";'
+      '';
+      });
+    });
+
+  unstable = common.overrideAttrs(prevAttrs: {
+    pname = "ath9k-htc-blobless-firmware-unstable";
+    version = "2022-05-22";
+    src = fetchFromGitHub {
+      owner = "qca";
+      repo = "open-ath9k-htc-firmware";
+      rev = "d856466a068afe4069335257c0d28295ff777d92";
+      hash = "sha256-9OE6qYGABeXjf1r/Depd+811EJ2e8I0Ni5ePHSOh9G4=";
+    };
+  });
+
+in
+  if enableUnstable
+  then unstable
+  else stable
diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
new file mode 100644
index 000000000000..4234f91ef978
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-2022-05-22.nix
@@ -0,0 +1,26 @@
+rec {
+  BASEDIR="$NIX_BUILD_TOP";
+BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
+DL_DIR = "${TOOLCHAIN_DIR}/dl";
+GMP_SUM = "f51c99cb114deb21a60075ffb494c1a210eb9d7cb729ed042ddb7de9534451ea";
+GMP_URL = "https://ftp.gnu.org/gnu/gmp/gmp-${GMP_VER}.tar.bz2";
+GCC_URL = "https://ftp.gnu.org/gnu/gcc/gcc-${GCC_VER}/gcc-${GCC_VER}.tar.gz";
+BINUTILS_DIR = "binutils-${BINUTILS_VER}";
+GCC_VER = "10.2.0";
+MPFR_URL = "https://ftp.gnu.org/gnu/mpfr/mpfr-${MPFR_VER}.tar.bz2";
+MPC_VER = "1.1.0";
+GMP_DIR = "gmp-${GMP_VER}";
+MPC_URL = "https://ftp.gnu.org/gnu/mpc/mpc-${MPC_VER}.tar.gz";
+GCC_DIR = "gcc-${GCC_VER}";
+MPC_SUM = "6985c538143c1208dcb1ac42cedad6ff52e267b47e5f970183a3e75125b43c2e";
+GCC_SUM = "27e879dccc639cd7b0cc08ed575c1669492579529b53c9ff27b0b96265fa867d";
+BINUTILS_SUM = "7d24660f87093670738e58bcc7b7b06f121c0fcb0ca8fc44368d675a5ef9cff7";
+MPFR_DIR = "mpfr-${MPFR_VER}";
+MPC_DIR = "mpc-${MPC_VER}";
+MPFR_VER = "4.1.0";
+GMP_VER = "6.2.0";
+BINUTILS_VER = "2.35";
+BUILD_DIR = "${TOOLCHAIN_DIR}/build";
+MPFR_SUM = "feced2d430dd5a97805fa289fed3fc8ff2b094c02d05287fd6133e7f1f0ec926";
+TOOLCHAIN_DIR = "${BASEDIR}/toolchain";
+}
diff --git a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix b/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix
deleted file mode 100644
index 4234f91ef978..000000000000
--- a/pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-unstable-2022-05-22.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-rec {
-  BASEDIR="$NIX_BUILD_TOP";
-BINUTILS_URL = "https://ftp.gnu.org/gnu/binutils/binutils-${BINUTILS_VER}.tar.bz2";
-DL_DIR = "${TOOLCHAIN_DIR}/dl";
-GMP_SUM = "f51c99cb114deb21a60075ffb494c1a210eb9d7cb729ed042ddb7de9534451ea";
-GMP_URL = "https://ftp.gnu.org/gnu/gmp/gmp-${GMP_VER}.tar.bz2";
-GCC_URL = "https://ftp.gnu.org/gnu/gcc/gcc-${GCC_VER}/gcc-${GCC_VER}.tar.gz";
-BINUTILS_DIR = "binutils-${BINUTILS_VER}";
-GCC_VER = "10.2.0";
-MPFR_URL = "https://ftp.gnu.org/gnu/mpfr/mpfr-${MPFR_VER}.tar.bz2";
-MPC_VER = "1.1.0";
-GMP_DIR = "gmp-${GMP_VER}";
-MPC_URL = "https://ftp.gnu.org/gnu/mpc/mpc-${MPC_VER}.tar.gz";
-GCC_DIR = "gcc-${GCC_VER}";
-MPC_SUM = "6985c538143c1208dcb1ac42cedad6ff52e267b47e5f970183a3e75125b43c2e";
-GCC_SUM = "27e879dccc639cd7b0cc08ed575c1669492579529b53c9ff27b0b96265fa867d";
-BINUTILS_SUM = "7d24660f87093670738e58bcc7b7b06f121c0fcb0ca8fc44368d675a5ef9cff7";
-MPFR_DIR = "mpfr-${MPFR_VER}";
-MPC_DIR = "mpc-${MPC_VER}";
-MPFR_VER = "4.1.0";
-GMP_VER = "6.2.0";
-BINUTILS_VER = "2.35";
-BUILD_DIR = "${TOOLCHAIN_DIR}/build";
-MPFR_SUM = "feced2d430dd5a97805fa289fed3fc8ff2b094c02d05287fd6133e7f1f0ec926";
-TOOLCHAIN_DIR = "${BASEDIR}/toolchain";
-}
