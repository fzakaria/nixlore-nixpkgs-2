From: "Ate Eskola" <ajieskola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] More imporvements from SuperSandro
Date: Wed, 23 Jun 2021 16:33:45 +0000
Message-ID: <127932.patch.bdc43a43264f@nixpkgs.nixlore.dev>
In-Reply-To: <127932@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932/commits/bdc43a43264fea3cc8529215b04294d2a200c3af
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix    | 18 +++---
 .../development/compilers/dmd/sourcebuild.nix | 62 +++++++++----------
 pkgs/top-level/all-packages.nix               | 12 ++--
 3 files changed, 45 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 7b93d7a3b5ff..2507603dad29 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,21 +1,21 @@
 args @ { version, callPackage, ...}:
 if (version == "2.095.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
-  dmdSha256 = "sha256:0faca1y42a1h16aml4lb7z118mh9k9fjx3xlw3ki5f1h3ln91xhk";
-  druntimeSha256 = "sha256:0ad4pa5llr9m9wqbvfv4yrcra4zz9qxlh5kx43mrv48f9bcxm2ha";
-  phobosSha256 = "sha256:04w6jw4izix2vbw62j13wvz6q3pi7vivxnmxqj0g8904j5g0cxjl";
+  dmdSha256 = "0faca1y42a1h16aml4lb7z118mh9k9fjx3xlw3ki5f1h3ln91xhk";
+  druntimeSha256 = "0ad4pa5llr9m9wqbvfv4yrcra4zz9qxlh5kx43mrv48f9bcxm2ha";
+  phobosSha256 = "04w6jw4izix2vbw62j13wvz6q3pi7vivxnmxqj0g8904j5g0cxjl";
 } // args)
 else if (version == "2.096.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
-  dmdSha256 = "sha256:04s5z2skhvjjxwpgdffgksk6whd2jsyrqb5f57icp1qvm1ywz1vb";
-  druntimeSha256 = "sha256:1jzs6qrljs7nvq0dlld9l7f5n2yj306i5czpvxgxymbrcyzzh1q4";
-  phobosSha256 = "sha256:0jyxkdy6h35z1cv22pqhx136mcpg8h2hwxr4j4lixpzyr8kw0i4d";
+  dmdSha256 = "04s5z2skhvjjxwpgdffgksk6whd2jsyrqb5f57icp1qvm1ywz1vb";
+  druntimeSha256 = "1jzs6qrljs7nvq0dlld9l7f5n2yj306i5czpvxgxymbrcyzzh1q4";
+  phobosSha256 = "0jyxkdy6h35z1cv22pqhx136mcpg8h2hwxr4j4lixpzyr8kw0i4d";
 } // args)
 else if (version == "2.097.0") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
-  dmdSha256 = "sha256:0rbbsxz91sp9kmn8qjkqjbx5p49l4xldjf55bay22nc6v6k5p3mk";
-  druntimeSha256 = "sha256:18jwqvls0dwjxr1zf76igybrr5kq0p1raskm26hrih9jh47vlpdx";
-  phobosSha256 = "sha256:1ipa3804zqnvywqw0g7rcy3vvd16sik2gvhjg1r8klnqviizvhgh";
+  dmdSha256 = "0rbbsxz91sp9kmn8qjkqjbx5p49l4xldjf55bay22nc6v6k5p3mk";
+  druntimeSha256 = "18jwqvls0dwjxr1zf76igybrr5kq0p1raskm26hrih9jh47vlpdx";
+  phobosSha256 = "1ipa3804zqnvywqw0g7rcy3vvd16sik2gvhjg1r8klnqviizvhgh";
 } // args)
 
 else callPackage ./sourcebuild.nix ({
diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
index a807d8c19241..fe033272ada9 100644
--- a/pkgs/development/compilers/dmd/sourcebuild.nix
+++ b/pkgs/development/compilers/dmd/sourcebuild.nix
@@ -28,27 +28,27 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   srcs = [
-  (fetchFromGitHub {
-    owner = "dlang";
-    repo = "dmd";
-    rev = "v${version}";
-    sha256 = dmdSha256;
-    name = "dmd";
-  })
-  (fetchFromGitHub {
-    owner = "dlang";
-    repo = "druntime";
-    rev = "v${version}";
-    sha256 = druntimeSha256;
-    name = "druntime";
-  })
-  (fetchFromGitHub {
-    owner = "dlang";
-    repo = "phobos";
-    rev = "v${version}";
-    sha256 = phobosSha256;
-    name = "phobos";
-  })
+    (fetchFromGitHub {
+      owner = "dlang";
+      repo = "dmd";
+      rev = "v${version}";
+      sha256 = dmdSha256;
+      name = "dmd";
+    })
+    (fetchFromGitHub {
+      owner = "dlang";
+      repo = "druntime";
+      rev = "v${version}";
+      sha256 = druntimeSha256;
+      name = "druntime";
+    })
+    (fetchFromGitHub {
+      owner = "dlang";
+      repo = "phobos";
+      rev = "v${version}";
+      sha256 = phobosSha256;
+      name = "phobos";
+    })
   ];
 
   sourceRoot = ".";
@@ -56,11 +56,9 @@ stdenv.mkDerivation rec {
   # https://issues.dlang.org/show_bug.cgi?id=19553
   hardeningDisable = [ "fortify" ];
 
-  postUnpack = ''
+  postPatch = ''
     patchShebangs .
-  '';
 
-  postPatch = ''
     substituteInPlace dmd/test/dshell/test6952.d --replace "/usr/bin/env bash" "${bash}/bin/bash"
 
     rm dmd/test/runnable/gdb1.d
@@ -72,26 +70,26 @@ stdenv.mkDerivation rec {
     rm dmd/test/runnable/gdb15729.sh
     rm dmd/test/runnable/gdb4149.d
     rm dmd/test/runnable/gdb4181.d
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+  '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace phobos/std/socket.d --replace "foreach (name; names)" "names = []; foreach (name; names)"
   '';
 
-  nativeBuildInputs = [ makeWrapper unzip which gdb git ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin [ Foundation ];
+  nativeBuildInputs = [ makeWrapper unzip which git ];
 
-  buildInputs = [ curl tzdata ];
+  buildInputs = [ gdb curl tzdata ]
+    ++ lib.optional stdenv.isDarwin [ Foundation gdb ];
 
   bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
-  osname = if stdenv.hostPlatform.isDarwin then
+  osname = if stdenv.isDarwin then
     "osx"
   else
     stdenv.hostPlatform.parsed.kernel.name;
-  top = "$(echo $NIX_BUILD_TOP)";
+  top = "$NIX_BUILD_TOP";
   pathToDmd = "${top}/dmd/generated/${osname}/release/${bits}/dmd";
 
-  # Buid and install are based on http://wiki.dlang.org/Building_DMD
+  # Build and install are based on http://wiki.dlang.org/Building_DMD
   buildPhase = ''
     cd dmd
     make -j$NIX_BUILD_CORES -f posix.mak INSTALL_DIR=$out BUILD=release ENABLE_RELEASE=1 PIC=1 HOST_DMD=${HOST_DMD}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 71442240836a..212c9a959605 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4066,16 +4066,16 @@ in
 
   dleyna-server = callPackage ../development/libraries/dleyna-server { };
 
-  dmd_2_95 = callPackage ../development/compilers/dmd
-  { version = "2.095.1";
+  dmd_2_95 = callPackage ../development/compilers/dmd {
+    version = "2.095.1";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
-  dmd_2_96 = callPackage ../development/compilers/dmd
-  { version = "2.096.1";
+  dmd_2_96 = callPackage ../development/compilers/dmd {
+    version = "2.096.1";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
-  dmd_2_97 = callPackage ../development/compilers/dmd
-  { version = "2.097.0";
+  dmd_2_97 = callPackage ../development/compilers/dmd {
+    version = "2.097.0";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
   dmd = dmd_2_97;
