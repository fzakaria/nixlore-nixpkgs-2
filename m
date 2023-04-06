From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libffi-wasm-ghc: init at unstable-2022-11-10
Date: Thu, 06 Apr 2023 14:19:22 +0000
Message-ID: <225000.patch.242c1362e6d4@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000/commits/242c1362e6d47e23461e9f840f772d3de36946df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/non-hackage-packages.nix  |  3 +
 .../libraries/libffi-wasm-ghc/codegen.nix     | 32 ++++++++++
 .../libraries/libffi-wasm-ghc/default.nix     | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/libraries/libffi-wasm-ghc/codegen.nix
 create mode 100644 pkgs/development/libraries/libffi-wasm-ghc/default.nix

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index beb81a58d863..e805546bb3f5 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -38,4 +38,7 @@ self: super: {
   # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
+
+  # Codegen tool used by GHC for wasm FFI support
+  libffi-wasm = self.callPackage ../libraries/libffi-wasm-ghc/codegen.nix { };
 }
diff --git a/pkgs/development/libraries/libffi-wasm-ghc/codegen.nix b/pkgs/development/libraries/libffi-wasm-ghc/codegen.nix
new file mode 100644
index 000000000000..3147cda8c475
--- /dev/null
+++ b/pkgs/development/libraries/libffi-wasm-ghc/codegen.nix
@@ -0,0 +1,32 @@
+{ mkDerivation
+, fetchFromGitLab
+, base
+, bytestring
+, language-c
+, lib
+, pretty
+, tasty
+, unliftio
+}:
+mkDerivation {
+  pname = "libffi-wasm";
+  version = "unstable-2022-11-10";
+  src = fetchFromGitLab {
+    domain = "gitlab.haskell.org";
+    owner = "ghc";
+    repo = "libffi-wasm";
+    rev = "4914da7d7b8b68abf575a47bf88f64b8e1c47ca7";
+    sha256 = "0x06bp1mr977g7w4pinp010rfipg3r4l0h92dc9jplbw2lxswhnm";
+  };
+  isLibrary = false;
+  isExecutable = true;
+  libraryHaskellDepends = [ base bytestring language-c pretty ];
+  executableHaskellDepends = [ base bytestring unliftio ];
+  testHaskellDepends = [ base tasty ];
+  doHaddock = false;
+  doCheck = true;
+  license = lib.licenses.bsd3;
+  maintainers = [ lib.maintainers.sternenseemann ];
+  mainProgram = "libffi-wasm";
+  homepage = "https://gitlab.haskell.org/ghc/libffi-wasm/";
+}
diff --git a/pkgs/development/libraries/libffi-wasm-ghc/default.nix b/pkgs/development/libraries/libffi-wasm-ghc/default.nix
new file mode 100644
index 000000000000..b237d35e8d31
--- /dev/null
+++ b/pkgs/development/libraries/libffi-wasm-ghc/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, buildPackages
+}:
+
+let
+  # Codegen tool written by GHC upstream to generate the source for their port of
+  # libffi for wasm
+  libffi-wasm = buildPackages.haskellPackages.libffi-wasm;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit (libffi-wasm) pname version src;
+
+  nativeBuildInputs = [
+    libffi-wasm
+  ];
+
+  dontConfigure = true;
+
+  CFLAGS = [
+    "-Wall"
+    "-Wextra"
+    "-DNDEBUG"
+    "-O3"
+    "-Icbits"
+  ];
+
+  # Based on https://gitlab.haskell.org/ghc/libffi-wasm/-/blob/master/.gitlab-ci.yml
+  buildPhase = ''
+    runHook preBuild
+
+    set -x
+
+    libffi-wasm
+
+    for f in cbits/ffi cbits/ffi_call cbits/ffi_closure; do
+      $CC $CFLAGS -c "$f.c" -o "$f.o"
+    done
+
+    $AR -rc libffi.a cbits/*.o
+
+    set +x
+
+    runHook postBuild
+  '';
+
+  outputs = [ "out" "dev" ];
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t "$dev/include" cbits/*.h
+    install -Dm755 -t "$out/lib" libffi.a
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (libffi-wasm.meta) maintainers license homepage;
+    platforms = lib.platforms.wasi;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bb7106122dd..238a423bcbe4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22328,6 +22328,8 @@ with pkgs;
     doCheck = false;
   };
 
+  libffi-wasm-ghc = callPackage ../development/libraries/libffi-wasm-ghc { };
+
   libfreeaptx = callPackage ../development/libraries/libfreeaptx { };
 
   libfreefare = callPackage ../development/libraries/libfreefare {
