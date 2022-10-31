From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 01:01:58 +0000
Message-ID: <198738.patch.6c3c521d8030@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738/commits/6c3c521d8030fbf31ba1f89783a86358500095fa
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides cross compiling toolchains under crosstoolNgToolchains.
---
 .../compilers/crosstool-ng/configs.nix        | 30 +++++++
 .../compilers/crosstool-ng/default.nix        | 88 +++++++++++++++++++
 .../compilers/crosstool-ng/fetcher.nix        | 55 ++++++++++++
 .../compilers/crosstool-ng/toolchains.nix     | 55 ++++++++++++
 pkgs/top-level/all-packages.nix               | 16 ++++
 5 files changed, 244 insertions(+)
 create mode 100644 pkgs/development/compilers/crosstool-ng/configs.nix
 create mode 100644 pkgs/development/compilers/crosstool-ng/default.nix
 create mode 100644 pkgs/development/compilers/crosstool-ng/fetcher.nix
 create mode 100644 pkgs/development/compilers/crosstool-ng/toolchains.nix

diff --git a/pkgs/development/compilers/crosstool-ng/configs.nix b/pkgs/development/compilers/crosstool-ng/configs.nix
new file mode 100644
index 000000000000..392b9208261b
--- /dev/null
+++ b/pkgs/development/compilers/crosstool-ng/configs.nix
@@ -0,0 +1,30 @@
+{
+  aarch64-unknown-linux-gnu = {
+    configFromSample = "aarch64-unknown-linux-gnu";
+    sourceSha256 = "sha256-+3PKqAkkeHcxQgylTWq3JuxuyjuvSuaG4XvoqaUA2aM=";
+  };
+  arm-unknown-linux-gnueabi = {
+    configFromSample = "arm-unknown-linux-gnueabi";
+    sourceSha256 = "sha256-mG0fY8tALheUwwBhYIP322nMwbzgatKo/Ph+1CblHM4";
+  };
+  mips-unknown-linux-gnu = {
+    configFromSample = "mips-unknown-linux-gnu";
+    sourceSha256 = "sha256-BG2KZEcCoi4NlbU1zlBUxdjjcOxLfCD7Jq5t8gMExfY=";
+  };
+  mips64-unknown-linux-gnu = {
+    configFromSample = "mips64-unknown-linux-gnu";
+    sourceSha256 = "sha256-2VRfA1/7SjO6hRnZZwZ3CgxlWKWcbYhMVr9WU8wh8AY=";
+  };
+  powerpc64le-unknown-linux-gnu = {
+    configFromSample = "powerpc64le-unknown-linux-gnu";
+    sourceSha256 = "sha256-rDsBUeBZII/oUFxLOVrEXuPAhMJlFEkX2dd/aN+JYk8=";
+  };
+  riscv64-unknown-elf = {
+    configFromSample = "riscv64-unknown-elf";
+    sourceSha256 = "sha256-mFFJj+HR8vBKr2Wnm56nYZZDyfpy56t2qB76yr36RMw=";
+  };
+  riscv64-unknown-linux-gnu = {
+    configFromSample = "riscv64-unknown-linux-gnu";
+    sourceSha256 = "sha256-z17r1FbCBxJDYnmntDg2ZN9Tmke6QlJQ2DvzmdRp/fQ=";
+  };
+}
diff --git a/pkgs/development/compilers/crosstool-ng/default.nix b/pkgs/development/compilers/crosstool-ng/default.nix
new file mode 100644
index 000000000000..f09f8db8e020
--- /dev/null
+++ b/pkgs/development/compilers/crosstool-ng/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, autoconf
+, automake
+, binutils
+, bison
+, flex
+, gnum4
+, help2man
+, libtool
+, makeWrapper
+, ncurses
+, perl
+, python3
+, texinfo
+, unzip
+, wget
+, which
+}:
+
+stdenv.mkDerivation rec {
+  pname = "crosstool-ng";
+  version = "1.25.0";
+
+  src = fetchurl {
+    url = "http://crosstool-ng.org/download/crosstool-ng/crosstool-ng-${version}.tar.xz";
+    sha256 = "sha256-aBYvNCJDzUGJ7XwfTjuxMCyqPyy7+DMYeb0B/gbGDNM=";
+  };
+
+  patches = [
+    # fix zlib download error
+    # remove in next release
+    (
+      fetchpatch {
+        name = "fix-zlib-download.patch";
+        url = "https://github.com/crosstool-ng/crosstool-ng/commit/878a16a13af1024356f2aa623ef7419ec82d4d76.patch";
+        sha256 = "sha256-yiui/i4JSEnR8G4fBydTpdI5yw8f6G6XiwuA3Axy4c4=";
+      }
+    )
+  ];
+
+  nativeBuildInputs = [
+    # remove in next release
+    autoconf
+    automake
+
+    binutils
+    bison
+    flex
+    help2man
+    libtool
+    makeWrapper
+    ncurses
+    python3
+    texinfo
+    unzip
+    wget
+    which
+  ];
+
+  preConfigure = ''
+    # let crosstool-ng find zlib 1.2.13
+    # remove in next release
+    patchShebangs .
+    touch packages/zlib/1.2.13/version.desc
+    ./bootstrap
+  '';
+
+  postInstall = ''
+    # add runtime dependencies to build toolchain
+    wrapProgram "$out/bin/ct-ng" \
+      --prefix PATH : ${lib.makeBinPath [ wget gnum4 which perl autoconf automake python3 binutils ]}
+  '';
+
+  # binutils interfere with code signing on darwin
+  dontStrip = stdenv.isDarwin;
+
+  meta = with lib; {
+    homepage = "https://crosstool-ng.github.io/";
+    description = "A versatile (cross-)toolchain generator";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ jiegec ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/development/compilers/crosstool-ng/fetcher.nix b/pkgs/development/compilers/crosstool-ng/fetcher.nix
new file mode 100644
index 000000000000..1bf4f515305c
--- /dev/null
+++ b/pkgs/development/compilers/crosstool-ng/fetcher.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, crosstool-ng
+, cacert
+, writeShellScript
+, preferLocalBuild ? true
+}:
+
+{ name
+, sha256
+  # use config from samples
+, configFromSample ? ""
+  # provide config content
+, configContent ? ""
+}:
+
+stdenv.mkDerivation {
+  pname = "crosstool-ng-src-${name}";
+  version = crosstool-ng.version;
+
+  unpackPhase = ''
+    if [ ! -z "${configFromSample}" ]
+    then
+      ct-ng ${configFromSample}
+    else
+      echo "${configContent}" > .config
+    fi
+
+    # override folders in config
+    mkdir -p tarballs
+    echo CT_LOCAL_TARBALLS_DIR=$PWD/tarballs >> .config
+    echo CT_PREFIX_DIR=$PWD/prefix >> .config
+  '';
+
+  buildPhase = ''
+    unset CC CXX
+    ct-ng source
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r tarballs $out/
+    cp .config $out/
+  '';
+
+  nativeBuildInputs = [ crosstool-ng cacert ];
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = sha256;
+
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+  inherit preferLocalBuild;
+}
+
diff --git a/pkgs/development/compilers/crosstool-ng/toolchains.nix b/pkgs/development/compilers/crosstool-ng/toolchains.nix
new file mode 100644
index 000000000000..744b03afb85a
--- /dev/null
+++ b/pkgs/development/compilers/crosstool-ng/toolchains.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, crosstool-ng
+, crosstool-ng-fetcher
+, cacert
+, python3
+, writeShellScript
+}:
+
+let toolchains = import ./configs.nix;
+in
+(builtins.mapAttrs
+  (name: { configFromSample, sourceSha256 }: stdenv.mkDerivation {
+    pname = "crosstool-ng-toolchain-${name}";
+    version = crosstool-ng.version;
+    src = crosstool-ng-fetcher {
+      inherit name;
+      sha256 = sourceSha256;
+      inherit configFromSample;
+    };
+
+    unpackPhase = ''
+      cp -r $src/.config .
+      chmod +w .config
+      echo CT_LOCAL_TARBALLS_DIR=$src/tarballs >> .config
+      echo CT_PREFIX_DIR=$PWD/prefix >> .config
+    '';
+
+    buildPhase = ''
+      unset CC CXX
+      ct-ng build
+    '';
+
+    installPhase = ''
+      cp -r prefix $out
+      rm -f $out/build.log.gz
+    '';
+
+    nativeBuildInputs = [ crosstool-ng python3 ];
+
+    # Fix error: '-Wformat-security' when building gcc
+    hardeningDisable = [ "format" ];
+
+    # patchelf complains wrong ELF type
+    dontPatchELF = true;
+
+    meta = with lib; {
+      homepage = "https://crosstool-ng.github.io/";
+      description = "toolchain built by crosstool-ng";
+      license = licenses.gpl2;
+      maintainers = with maintainers; [ jiegec ];
+      platforms = platforms.unix;
+    };
+  })
+  toolchains)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e7026855ab1..7f61e7b1cfa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13587,6 +13587,22 @@ with pkgs;
 
   cotton = callPackage ../development/tools/cotton { };
 
+  crosstool-ng = callPackage ../development/compilers/crosstool-ng { };
+
+  crosstool-ng-fetcher = callPackage ../development/compilers/crosstool-ng/fetcher.nix { };
+
+  crosstoolNgToolchains = callPackage ../development/compilers/crosstool-ng/toolchains.nix { };
+
+  crosstoolNgGcc = builtins.mapAttrs (name: value: wrapCCWith {
+    cc = value;
+    libc = value;
+    bintools = bintools.override {
+      libc = value;
+      # do not override dynamic linker
+      sharedLibraryLoader = null;
+    };
+  }) crosstoolNgToolchains;
+
   inherit (callPackages ../development/compilers/crystal {
     llvmPackages = if stdenv.system == "aarch64-darwin" then llvmPackages_11 else llvmPackages_10;
   })
