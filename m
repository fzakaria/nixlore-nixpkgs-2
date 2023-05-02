From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] musl: 1.2.3 -> 1.2.5
Date: Tue, 02 May 2023 08:58:33 +0000
Message-ID: <229439.patch.697ece4455a5@nixpkgs.nixlore.dev>
In-Reply-To: <229439@nixpkgs.nixlore.dev>
References: <229439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439/commits/697ece4455a59b7dc686e04edcd4e000697e4f18
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes the implementation of strverscmp(), so the libtasn1
patch that negates the test can now be removed.
---
 .../libraries/abseil-cpp/202103.nix           |  2 ++
 .../libraries/abseil-cpp/202301.nix           |  2 ++
 .../libraries/libtasn1/default.nix            |  9 ---------
 pkgs/os-specific/linux/musl/default.nix       | 19 +++++++------------
 4 files changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
index 04af3153719a..3eca133dafe1 100644
--- a/pkgs/development/libraries/abseil-cpp/202103.nix
+++ b/pkgs/development/libraries/abseil-cpp/202103.nix
@@ -59,5 +59,7 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.all;
     maintainers = [ maintainers.andersk ];
+    # Requires LFS64 APIs. 202401 and later are fine.
+    broken = stdenv.hostPlatform.isMusl;
   };
 }
diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
index 62d98d77a38f..ab9d477c3850 100644
--- a/pkgs/development/libraries/abseil-cpp/202301.nix
+++ b/pkgs/development/libraries/abseil-cpp/202301.nix
@@ -44,5 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.asl20;
     platforms = platforms.all;
     maintainers = [ maintainers.andersk ];
+    # Requires LFS64 APIs. 202401 and later are fine.
+    broken = stdenv.hostPlatform.isMusl;
   };
 })
diff --git a/pkgs/development/libraries/libtasn1/default.nix b/pkgs/development/libraries/libtasn1/default.nix
index 3c630bac630d..ef0b52ac8f50 100644
--- a/pkgs/development/libraries/libtasn1/default.nix
+++ b/pkgs/development/libraries/libtasn1/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , perl
 , texinfo
 
@@ -20,14 +19,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-FhPwrBz0hNbsDOO4wG1WJjzHJC8cI7MNgtI940WmP3o=";
   };
 
-  # Patch borrowed from alpine to work around a specific test failure with musl libc
-  # Upstream is patching this test in their own CI because that CI is using alpine and thus musl
-  # https://github.com/gnutls/libtasn1/commit/06e7433c4e587e2ba6df521264138585a63d07c7#diff-037ea159eb0a7cb0ac23b851e66bee30fb838ee8d0d99fa331a1ba65283d37f7R293
-  patches = lib.optional stdenv.hostPlatform.isMusl (fetchpatch {
-    url = "https://git.alpinelinux.org/aports/plain/main/libtasn1/failed-test.patch?id=aaed9995acc1511d54d5d93e1ea3776caf4aa488";
-    sha256 = "sha256-GTfwqEelEsGtLEcBwGRfBZZz1vKXRfWXtMx/409YqX8=";
-  });
-
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "dev";
 
diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index eb2487936647..4bb6382d6a69 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -44,11 +44,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "musl";
-  version = "1.2.3";
+  version = "1.2.5";
 
   src = fetchurl {
     url    = "https://musl.libc.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-fVsLYGJSHkYn4JnkydyCSNMqMChelZt+7Kp4DPjP1KQ=";
+    sha256 = "qaEYu+hNh2TaDqDSizqz+uhHf8fkCF2QECuFlvx8deQ=";
   };
 
   enableParallelBuilding = true;
@@ -71,12 +71,6 @@ stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/openwrt/openwrt/87606e25afac6776d1bbc67ed284434ec5a832b4/toolchain/musl/patches/300-relative.patch";
       sha256 = "0hfadrycb60sm6hb6by4ycgaqc9sgrhh42k39v8xpmcvdzxrsq2n";
     })
-
-    # fix parsing lines with optional fields in fstab etc. NOTE: Remove for the next release since it has been merged upstream
-    (fetchurl {
-      url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
-      sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
-    })
   ];
   CFLAGS = [ "-fstack-protector-strong" ]
     ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
@@ -151,10 +145,11 @@ stdenv.mkDerivation rec {
     license     = licenses.mit;
     platforms   = [
       "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
-      "armv7l-linux" "i686-linux" "x86_64-linux" "m68k-linux"
-      "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux"
-      "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux"
-      "riscv64-linux" "s390x-linux"
+      "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux"
+      "microblaze-linux" "microblazeel-linux" "mips-linux"
+      "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux"
+      "powerpc64le-linux" "riscv32-linux" "riscv64-linux"
+      "s390x-linux" "x86_64-linux"
     ];
     maintainers = with maintainers; [ thoughtpolice dtzWill ];
   };
