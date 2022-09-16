From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] vosk: init at 0.3.43
Date: Fri, 16 Sep 2022 13:50:10 +0000
Message-ID: <191497.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/b2da849c1c4c838e985ac94bc80367fb82a43380
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/vosk/default.nix |  47 +++++++++++
 pkgs/tools/audio/vosk/kaldi.nix   | 125 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |   2 +
 3 files changed, 174 insertions(+)
 create mode 100644 pkgs/tools/audio/vosk/default.nix
 create mode 100644 pkgs/tools/audio/vosk/kaldi.nix

diff --git a/pkgs/tools/audio/vosk/default.nix b/pkgs/tools/audio/vosk/default.nix
new file mode 100644
index 000000000000..d4fda7fe2ce6
--- /dev/null
+++ b/pkgs/tools/audio/vosk/default.nix
@@ -0,0 +1,47 @@
+{ lib, callPackage, stdenv, fetchFromGitHub, openblas, libf2c }:
+let
+  # It requires a special fork that needs to be built differently than how kaldi gets built in nixpkgs.
+  kaldi = callPackage ./kaldi.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "vosk-api";
+  version = "0.3.43";
+
+  src = fetchFromGitHub {
+    owner = "alphacep";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-SbCZx+G5q/W7CBVbmGZYf2ubhUJXtSTzaFAwQEJEt3Y=";
+  };
+
+  sourceRoot = "source/src";
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '-I$(KALDI_ROOT)/src' '-I${kaldi.src}/src' \
+      --replace '-I$(OPENFST_ROOT)/include' '-I${kaldi.openfst.src}/src/include'
+  '';
+
+  buildInputs = [ openblas kaldi kaldi.openfst libf2c ];
+
+  makeFlags = [
+    "KALDI_ROOT=${kaldi}"
+    "OPENBLAS_ROOT=${openblas}"
+    "USE_SHARED=1"
+    "EXT=${let ext = stdenv.hostPlatform.extensions.sharedLibrary; in lib.substring 1 (lib.stringLength ext - 1) ext}"
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    install -D libvosk${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libvosk${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
+  meta = with lib; {
+    homepage = "https://alphacephei.com/vosk/";
+    description = "Offline speech recognition API";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sbruder ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
new file mode 100644
index 000000000000..d082e1000cb2
--- /dev/null
+++ b/pkgs/tools/audio/vosk/kaldi.nix
@@ -0,0 +1,125 @@
+{ lib
+, openfst
+, fetchFromGitHub
+, stdenv
+, writeText
+, autoconf
+, automake
+, libtool
+, gfortran
+, openblas
+}:
+let
+  openfst' = openfst.overrideAttrs (oldAttrs: {
+    version = "1.8.0"; # this needs to match the version from kaldi/tools/Makefile
+
+    # not pinned, so it should be updated to the latest version when updating kaldi
+    src = fetchFromGitHub {
+      owner = "alphacep";
+      repo = "openfst";
+      rev = "7dfd808194105162f20084bb4d8e4ee4b65266d5";
+      sha256 = "sha256-XiPR4AaSa/7OqYoYZOwlW3UhAsYmscBE36xffI2gPPg=";
+    };
+
+    # from OPENFST_CONFIGURE in kaldi/tools/Makefile
+    configureFlags = [
+      "--enable-shared"
+      "--enable-far"
+      "--enable-ngram-fsts"
+      "--enable-lookahead-fsts"
+      "--with-pic"
+    ];
+  });
+
+  # pinned in kaldi/tools/Makefile
+  cub = fetchFromGitHub {
+    owner = "nvidia";
+    repo = "cub";
+    rev = "1.8.0";
+    sha256 = "sha256-j52BSkTItExznQApZbv868ipU4SCAu0EOqljzzKnIdk=";
+    meta.license = lib.licenses.bsd3;
+  };
+
+  # When updating, always update the git revision (rev) and the version base.
+  # The version base can be obtained by running src/base/get_version.sh in the kaldi source.
+  # Only the first three components (major.minor.patch) should be put in here,
+  # the last one (short git commit hash) will automatically be appended
+  version_base = "5.5.1046";
+  rev = "76cd51d44c0a61e3905c35cadb2ec5f54f3e42d1";
+in
+stdenv.mkDerivation rec {
+  pname = "kaldi";
+  version = "${version_base}-${lib.substring 0 5 rev}";
+
+  src = fetchFromGitHub {
+    owner = "alphacep";
+    repo = "kaldi";
+    inherit rev;
+    sha256 = "sha256-utsHBkkjQzUcsPeEuag7BMf9wSdZxEO98aGEP4iFx30=";
+  };
+
+  sourceRoot = "source/src";
+
+  postPatch = ''
+    # disable script (requires .git) and hardcode version
+    echo > base/get_version.sh
+    ln -s ${writeText "version.h" ''
+      #define KALDI_VERSION "${version}"
+      #define KALDI_GIT_HEAD "${rev}"
+    ''} base/version.h
+
+    # otherwise /build/source/src/lib gets added to RPATH
+    substituteInPlace makefiles/default_rules.mk \
+      --replace '-Wl,-rpath -Wl,$(KALDILIBDIR)' "-Wl,-rpath, -Wl,$out/lib" \
+      --replace '-Wl,-rpath=$(shell readlink -f $(KALDILIBDIR))' "-Wl,-rpath=$out/lib"
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+  ];
+
+  buildInputs = [
+    gfortran.cc.lib
+    # Vosk’s guide states that their Kaldi fork requires OpenBLAS with CLAPACK.
+    # However, it works just as well with regular OpenBLAS,
+    # which also avoids introducing a different OpenBLAS derivation.
+    openblas
+  ];
+
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    patchShebangs configure
+  '';
+
+  dontAddPrefix = true;
+  configureFlags = [
+    "--shared"
+    "--fst-root=${openfst'}"
+    "--fst-version=${openfst'.version}"
+    "--cub-root=${cub}"
+    "--openblas-root=${openblas}"
+  ];
+
+  makeFlags = [ "online2" "lm" "rnnlm" ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -rL lib $out/lib
+    runHook postInstall
+  '';
+
+  passthru = {
+    openfst = openfst';
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/alphacep/kaldi/tree/vosk";
+    description = "Kaldi fork for the Vosk offline speech recognition API";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25f97b0d24ac..52453b9b4763 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12090,6 +12090,8 @@ with pkgs;
 
   vorbisgain = callPackage ../tools/misc/vorbisgain { };
 
+  vosk = callPackage ../tools/audio/vosk { };
+
   vpnc = callPackage ../tools/networking/vpnc { };
 
   vpnc-scripts = callPackage ../tools/networking/vpnc-scripts { };
