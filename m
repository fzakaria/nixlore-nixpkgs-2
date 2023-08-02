From: "dxo" <hi@d-xo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwuzla: unstable-2022-10-03 -> 0.1.0
Date: Wed, 02 Aug 2023 12:37:22 +0000
Message-ID: <246779.patch.7674ec8676fb@nixpkgs.nixlore.dev>
In-Reply-To: <246779@nixpkgs.nixlore.dev>
References: <246779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246779/commits/7674ec8676fb93e527d2991a65fe74be14136844
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/bitwuzla/default.nix        | 81 ++++++++++---------
 1 file changed, 43 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
index 4af4058339d9..c7429de6f1db 100644
--- a/pkgs/applications/science/logic/bitwuzla/default.nix
+++ b/pkgs/applications/science/logic/bitwuzla/default.nix
@@ -2,62 +2,67 @@
 , fetchFromGitHub
 , lib
 , python3
-, cmake
-, lingeling
-, btor2tools
-, symfpu
-, gtest
+, meson
+, ninja
+, git
 , gmp
+, gtest
 , cadical
-, minisat
-, picosat
+, symfpu
+, kissat
 , cryptominisat
-, zlib
 , pkg-config
-  # "*** internal error in 'lglib.c': watcher stack overflow" on aarch64-linux
-, withLingeling ? !stdenv.hostPlatform.isAarch64
+, writeTextDir
 }:
 
 stdenv.mkDerivation rec {
   pname = "bitwuzla";
-  version = "unstable-2022-10-03";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "bitwuzla";
     repo = "bitwuzla";
-    rev = "3bc0f9f1aca04afabe1aff53dd0937924618b2ad";
-    hash = "sha256-UXZERl7Nedwex/oUrcf6/GkDSgOQ537WDYm117RfvWo=";
+    rev = "${version}";
+    hash = "sha256-+c7fOuQUXtPq0GL/AXH4PjRQL1VDtB2RBSm2xlCtLH4=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ python3 meson ninja pkg-config git gtest ];
   buildInputs = [
-    cadical
+    gmp.dev
     cryptominisat
-    picosat
-    minisat
-    btor2tools
-    symfpu
-    gmp
-    zlib
-  ] ++ lib.optional withLingeling lingeling;
+  ];
+
+  # I guess these should go in the outputs of the respective packages...
+  cadical-pc = writeTextDir "cadical.pc" ''
+    Name: cadical
+    Version: 1.5.3
+    Description: cadical
+    Libs: -L${cadical.lib}/lib -lcadical
+    Cflags: -I${cadical.dev}/include
+  '';
+  kissat-pc = writeTextDir "kissat.pc" ''
+    Name: kissat
+    Version: 3.0.0
+    Description: kissat
+    Libs: -L${kissat.lib}/lib -lkissat
+    Cflags: -I${kissat.dev}/include
+  '';
+  symfpu-pc = writeTextDir "symfpu.pc" ''
+    Name: symfpu
+    Version: 0.0.1
+    Description: symfpu
+    Cflags: -I${symfpu}
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DPicoSAT_INCLUDE_DIR=${lib.getDev picosat}/include/picosat"
-    "-DBtor2Tools_INCLUDE_DIR=${lib.getDev btor2tools}/include/btor2parser"
-    "-DBtor2Tools_LIBRARIES=${lib.getLib btor2tools}/lib/libbtor2parser${stdenv.hostPlatform.extensions.sharedLibrary}"
-  ] ++ lib.optional doCheck "-DTESTING=YES";
+    export PKG_CONFIG_PATH=${kissat-pc}:${symfpu-pc}:${cadical-pc}:$PKG_CONFIG_PATH
+    python3 ./configure.py --shared --prefix $out
+    cd build
 
-  nativeCheckInputs = [ python3 gtest ];
-  # two tests fail on darwin and 3 on aarch64-linux
-  doCheck = stdenv.hostPlatform.isLinux && (!stdenv.hostPlatform.isAarch64);
-  preCheck = let
-    var = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-  in
-    ''
-      export ${var}=$(readlink -f lib)
-      patchShebangs ..
-    '';
+    runHook postConfigure
+  '';
 
   meta = with lib; {
     description = "A SMT solver for fixed-size bit-vectors, floating-point arithmetic, arrays, and uninterpreted functions";
