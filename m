From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: init at 1.5.31
Date: Fri, 17 Sep 2021 23:52:30 +0000
Message-ID: <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
In-Reply-To: <138343@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343/commits/40ec6c3010ee6d1e5f414dc991f452c3bc1342bb
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 113 ++++++++++++------
 pkgs/top-level/all-packages.nix               |   2 +-
 2 files changed, 80 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index 9f2efdb409b9..64b888d10728 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -1,43 +1,88 @@
 { lib, stdenv, fetchurl, makeWrapper, jre, unzip }:
 
-stdenv.mkDerivation rec {
-  pname = "kotlin";
+let
   version = "1.5.31";
+  homepage = "https://kotlinlang.org/";
+  license = lib.licenses.asl20;
+  description = "A modern programming language that makes developers happier";
+in {
+  kotlin = stdenv.mkDerivation rec {
+    pname = "kotlin";
+    inherit version;
 
-  src = fetchurl {
-    url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
-    sha256 = "sha256-ZhERKG8+WsBqrzqUA9hp2alqF2tisUGBS+YmpHJJ/p4=";
+    src = fetchurl {
+      url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
+      sha256 = "sha256-ZhERKG8+WsBqrzqUA9hp2alqF2tisUGBS+YmpHJJ/p4=";
+    };
+
+    propagatedBuildInputs = [ jre ];
+    nativeBuildInputs = [ makeWrapper unzip ];
+
+    installPhase = ''
+      mkdir -p $out
+      rm "bin/"*.bat
+      mv * $out
+
+      for p in $(ls $out/bin/) ; do
+        wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;
+      done
+
+      if [ -f $out/LICENSE ]; then
+        install -D $out/LICENSE $out/share/kotlin/LICENSE
+        rm $out/LICENSE
+      fi
+    '';
+    meta = {
+      inherit homepage license description;
+      longDescription = ''
+        Kotlin is a modern but already mature programming language aimed to make
+        developers happier. It’s concise, safe, interoperable with Java and
+        other languages, and provides many ways to reuse code between multiple
+        platforms for productive programming.
+      '';
+      maintainers = with lib.maintainers; [ SubhrajyotiSen ];
+      platforms = lib.platforms.all;
+    };
   };
 
-  propagatedBuildInputs = [ jre ] ;
-  nativeBuildInputs = [ makeWrapper unzip ];
-
-  installPhase = ''
-    mkdir -p $out
-    rm "bin/"*.bat
-    mv * $out
-
-    for p in $(ls $out/bin/) ; do
-      wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;
-    done
-
-    if [ -f $out/LICENSE ]; then
-      install -D $out/LICENSE $out/share/kotlin/LICENSE
-      rm $out/LICENSE
-    fi
-  '';
-
-  meta = {
-    description = "General purpose programming language";
-    longDescription = ''
-      Kotlin is a statically typed language that targets the JVM and JavaScript.
-      It is a general-purpose language intended for industry use.
-      It is developed by a team at JetBrains although it is an OSS language
-      and has external contributors.
+  kotlin-native = stdenv.mkDerivation rec {
+    pname = "kotlin-native";
+    inherit version;
+
+    src = {
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-macos-aarch64-${version}.tar.gz";
+        sha256 = "00yqd7a562k2lsnxwxi6h690bprlpv5vfy6dy5zpsgi5c3ihbl7v";
+      };
+      x86_64-darwin = fetchurl {
+        url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-macos-x86_64-${version}.tar.gz";
+        sha256 = "1phs5l33hgvblwb46kqhd038lvwna56mvxfb9s9wv9h4ir525rzx";
+      };
+      x86_64-linux = fetchurl {
+        url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-linux-x86_64-${version}.tar.gz";
+        sha256 = "00xfvaxa687g4w0sda14n2c0y797qa77lrw4sahkzypfajg7wsv3";
+      };
+    }.${stdenv.system} or (throw "Unsupported sysetm: ${stdenv.system}");
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    installPhase = ''
+      mkdir -p $out
+      mv * $out
+
+      wrapProgram $out/bin/run_konan --prefix PATH ":" ${lib.makeBinPath [ jre ]}
     '';
-    homepage = "https://kotlinlang.org/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ SubhrajyotiSen ];
-    platforms = lib.platforms.all;
+    meta = {
+      inherit homepage license description;
+      longDescription = ''
+        Kotlin/Native is a technology for compiling Kotlin code to native
+        binaries, which can run without a virtual machine. It is an LLVM based
+        backend for the Kotlin compiler and native implementation of the Kotlin
+        standard library.
+      '';
+      maintainers = with lib.maintainers; [ fabianhjr malvo ];
+      # Missing non-x86_64-linux (specially armv7a/aarch64)
+      platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3934e52b50e..3c49b8bcabce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12033,7 +12033,7 @@ with pkgs;
 
   koka = haskell.lib.justStaticExecutables (haskellPackages.callPackage ../development/compilers/koka { });
 
-  kotlin = callPackage ../development/compilers/kotlin { };
+  inherit (callPackage ../development/compilers/kotlin { }) kotlin kotlin-native;
 
   lazarus = callPackage ../development/compilers/fpc/lazarus.nix {
     fpc = fpc;
