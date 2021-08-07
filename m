From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libbf: init at 2020.01.19
Date: Sat, 07 Aug 2021 13:05:37 +0000
Message-ID: <133016.patch.62d36db4e614@nixpkgs.nixlore.dev>
In-Reply-To: <133016@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016/commits/62d36db4e614c50e40a871f6d637b7b1e94327f4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly we need to manually link a proper library, this is mostly copied
from ArchLinux, but we also support building a static library.
---
 pkgs/development/libraries/libbf/default.nix | 74 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/libraries/libbf/default.nix

diff --git a/pkgs/development/libraries/libbf/default.nix b/pkgs/development/libraries/libbf/default.nix
new file mode 100644
index 000000000000..86ac9d6615d9
--- /dev/null
+++ b/pkgs/development/libraries/libbf/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, stdenv
+, fetchurl
+, mpfr
+, mpdecimal
+, gmp
+}:
+
+let
+  sharedExt = stdenv.hostPlatform.extensions.sharedLibrary;
+in
+
+stdenv.mkDerivation rec {
+  pname = "libbf";
+  # this format is used by everyone on repology, so let's adopt it
+  version = "2020.01.19";
+
+  src = fetchurl {
+    url = "https://bellard.org/libbf/libbf-${lib.replaceStrings [ "." ] [ "-" ] version}.tar.gz";
+    sha256 = "12g5jbb5xc7ysvis6bh1sxaydbsna8103m4khvrn66yli129m7f6";
+  };
+
+  # * delete all default CONFIG_* variables since they are checked using `ifdef`
+  # * delete CC= setting since Makefile ignores $CC from the environment
+  postPatch = ''
+    sed -i -e '/^CONFIG_[0-9A-Z]\+=/d' \
+      -e '/^CC=/d' \
+      Makefile
+  '';
+
+  # uses x86 assembler
+  doCheck = stdenv.hostPlatform.isx86;
+  checkInputs = [
+    mpfr
+    mpdecimal
+    gmp
+  ];
+  checkFlags = [
+    "CONFIG_BFTEST=y"
+  ];
+  checkTarget = "test";
+
+  makeFlags = lib.optionals stdenv.hostPlatform.avx2Support [
+    "CONFIG_AVX2=y"
+  ];
+
+  postBuild =
+    if stdenv.hostPlatform.isStatic then ''
+       $AR rc libbf.a libbf.o cutils.o
+       $RANLIB libbf.a
+    '' else ''
+       $CC -o libbf${sharedExt} -shared libbf.o cutils.o
+    '';
+
+  outputs = [ "out" "dev" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 -t "$out/lib" libbf${
+      if stdenv.hostPlatform.isStatic then ".a" else sharedExt
+    }
+    install -Dm644 -t "$dev/include" libbf.h
+    # choose not to install tinypi executable or the benchmark
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Small library to handle arbitrary precision floating point numbers";
+    license = lib.licenses.mit;
+    homepage = "https://bellard.org/libbf/";
+    maintainers = [ lib.maintainers.sternenseemann ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ee059f907b8..56a250117466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14847,6 +14847,8 @@ in
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  libbf = callPackage ../development/libraries/libbf { };
+
   libopcodes = callPackage ../development/libraries/libopcodes {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
