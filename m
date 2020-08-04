From: =?utf-8?q?Vladim=C3=83r_Ctibor?= <vladimir.ctibor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: init at 1.3.72
Date: Tue, 04 Aug 2020 17:25:11 +0000
Message-ID: <94671.patch.c64215dd5c10@nixpkgs.nixlore.dev>
In-Reply-To: <94671@nixpkgs.nixlore.dev>
References: <94671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94671/commits/c64215dd5c10c04d1d7642ddc1277b0389bf394c
X-GitHub-Login: vctibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../compilers/kotlin-native/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/compilers/kotlin-native/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3185a8f77e23..453e41cb76c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8500,6 +8500,12 @@
     githubId = 8889722;
     name = "Vitomir Čanadi";
   };
+  vctibor = {
+    name = "Vladim�r Ctibor";
+    email = "vladimir.ctibor@gmail.com";
+    github = "vctibor";
+    githubId = 54367119;
+  };
   vcunat = {
     name = "Vladimír Čunát";
     # vcunat@gmail.com predominated in commits before 2019/03
diff --git a/pkgs/development/compilers/kotlin-native/default.nix b/pkgs/development/compilers/kotlin-native/default.nix
new file mode 100644
index 000000000000..c45bc58762fd
--- /dev/null
+++ b/pkgs/development/compilers/kotlin-native/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, makeWrapper, jre, unzip }:
+
+let
+  version = "1.3.72";
+in stdenv.mkDerivation {
+  inherit version;
+  pname = "kotlin-native";
+
+  src = fetchurl {
+    url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-linux-${version}.tar.gz";
+    sha256 = "85534a02d7cb6c07f51945e98cd4c0f2644e8528176da17c351b605845857b8c";
+  };
+
+  propagatedBuildInputs = [ jre ] ;
+  buildInputs = [ makeWrapper unzip ] ;
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out
+
+    for p in $(ls $out/bin/) ; do
+      wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;
+    done
+
+    if [ -f $out/LICENSE ]; then
+      install -D $out/LICENSE $out/share/kotlin/LICENSE
+      rm $out/LICENSE
+    fi
+  '';
+
+  meta = {
+    description = "General purpose programming language";
+    longDescription = ''
+      Kotlin/Native is a technology for compiling Kotlin code to native binaries, which can run without a virtual machine. It is an LLVM based backend for the Kotlin compiler and native implementation of the Kotlin standard library.
+    '';
+    homepage = "https://kotlinlang.org/";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers;
+      [ vctibor ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4871dc63da0..db45b678cfa5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9055,6 +9055,8 @@ in
 
   kotlin = callPackage ../development/compilers/kotlin { };
 
+  kotlin-native = callPackage ../development/compilers/kotlin-native { };
+
   lazarus = callPackage ../development/compilers/fpc/lazarus.nix {
     fpc = fpc;
   };
