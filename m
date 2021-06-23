From: "Ate Eskola" <ajieskola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dmd 2.097.0 --> 2.097.2 Also replaced 2.095 legacy version with 2.092.1
Date: Wed, 23 Jun 2021 16:33:46 +0000
Message-ID: <127932.patch.07bd04971df2@nixpkgs.nixlore.dev>
In-Reply-To: <127932@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932/commits/07bd04971df25b72c79839320014fb4e762850fa
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix    | 24 ++++++++++++-------
 .../development/compilers/dmd/sourcebuild.nix | 16 ++++++++++++-
 pkgs/top-level/all-packages.nix               |  9 ++++---
 3 files changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 2507603dad29..6a4b9813d4eb 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,9 +1,16 @@
+# This file should support dmd versions 2.minor.patch in the long term where minor
+# is divisable by 4 and patch is the last available. Plus the latest stable
+# release.
+
+# Other versions might work by specifying the hashes and HOST_DMD in callPackage
+# parameters in the client side but they have not been tested
+
 args @ { version, callPackage, ...}:
-if (version == "2.095.1") then callPackage ./sourcebuild.nix ({
+if (version == "2.092.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
-  dmdSha256 = "0faca1y42a1h16aml4lb7z118mh9k9fjx3xlw3ki5f1h3ln91xhk";
-  druntimeSha256 = "0ad4pa5llr9m9wqbvfv4yrcra4zz9qxlh5kx43mrv48f9bcxm2ha";
-  phobosSha256 = "04w6jw4izix2vbw62j13wvz6q3pi7vivxnmxqj0g8904j5g0cxjl";
+  dmdSha256 = "1x4fspsk91cdf3pc3sfhhk47511acdbwd458wai2sirkqsdypmnm";
+  druntimeSha256 = "0rmqlnw1jlgsh6jjvw6bbmyn26v0xnygqdny699y93g0jldasas4";
+  phobosSha256 = "0mw4bad9af7z54dc2rs1aa9h63p3z6bf0fq14v2iyyq4y08ikxzc";
 } // args)
 else if (version == "2.096.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
@@ -11,13 +18,12 @@ else if (version == "2.096.1") then callPackage ./sourcebuild.nix ({
   druntimeSha256 = "1jzs6qrljs7nvq0dlld9l7f5n2yj306i5czpvxgxymbrcyzzh1q4";
   phobosSha256 = "0jyxkdy6h35z1cv22pqhx136mcpg8h2hwxr4j4lixpzyr8kw0i4d";
 } // args)
-else if (version == "2.097.0") then callPackage ./sourcebuild.nix ({
+else if (version == "2.097.2") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
-  dmdSha256 = "0rbbsxz91sp9kmn8qjkqjbx5p49l4xldjf55bay22nc6v6k5p3mk";
-  druntimeSha256 = "18jwqvls0dwjxr1zf76igybrr5kq0p1raskm26hrih9jh47vlpdx";
-  phobosSha256 = "1ipa3804zqnvywqw0g7rcy3vvd16sik2gvhjg1r8klnqviizvhgh";
+  dmdSha256 = "16ldkk32y7ln82n7g2ym5d1xf3vly3i31hf8600cpvimf6yhr6kb";
+  druntimeSha256 = "1sayg6ia85jln8g28vb4m124c27lgbkd6xzg9gblss8ardb8dsp1";
+  phobosSha256 = "0czg13h65b6qwhk9ibya21z3iv3fpk3rsjr3zbcrpc2spqjknfw5";
 } // args)
-
 else callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
 } // args) # caller needs to provide the hashes
diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
index fe033272ada9..e738116b50a5 100644
--- a/pkgs/development/compilers/dmd/sourcebuild.nix
+++ b/pkgs/development/compilers/dmd/sourcebuild.nix
@@ -56,11 +56,24 @@ stdenv.mkDerivation rec {
   # https://issues.dlang.org/show_bug.cgi?id=19553
   hardeningDisable = [ "fortify" ];
 
-  postPatch = ''
+  # Not using patches option to make it easy to patch, for example, dmd and
+  # Phobos at same time if that's required
+  patchPhase =
+  lib.optionalString (builtins.compareVersions version "2.092.1" <= 0) ''
+    patch -p1 -F3 --directory=druntime -i ${(fetchpatch {
+      url = "https://github.com/dlang/druntime/commit/438990def7e377ca1f87b6d28246673bb38022ab.patch";
+      sha256 = "0nxzkrd1rzj44l83j7jj90yz2cv01na8vn9d116ijnm85jl007b4";
+    })}
+
+  '' + ''
     patchShebangs .
 
+  '' + lib.optionalString (version == "2.092.1") ''
+    rm dmd/test/dshell/test6952.d
+  '' + lib.optionalString (builtins.compareVersions "2.092.1" version < 0) ''
     substituteInPlace dmd/test/dshell/test6952.d --replace "/usr/bin/env bash" "${bash}/bin/bash"
 
+  '' + ''
     rm dmd/test/runnable/gdb1.d
     rm dmd/test/runnable/gdb10311.d
     rm dmd/test/runnable/gdb14225.d
@@ -70,6 +83,7 @@ stdenv.mkDerivation rec {
     rm dmd/test/runnable/gdb15729.sh
     rm dmd/test/runnable/gdb4149.d
     rm dmd/test/runnable/gdb4181.d
+
   '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
   '' + lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 212c9a959605..4633fe2485e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4066,19 +4066,18 @@ in
 
   dleyna-server = callPackage ../development/libraries/dleyna-server { };
 
-  dmd_2_95 = callPackage ../development/compilers/dmd {
-    version = "2.095.1";
+  dmd_2_92 = callPackage ../development/compilers/dmd {
+    version = "2.092.1";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
   dmd_2_96 = callPackage ../development/compilers/dmd {
     version = "2.096.1";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
-  dmd_2_97 = callPackage ../development/compilers/dmd {
-    version = "2.097.0";
+  dmd = callPackage ../development/compilers/dmd {
+    version = "2.097.2";
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
-  dmd = dmd_2_97;
 
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
