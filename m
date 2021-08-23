From: "Malte Voos" <malte@malvo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: init at 1.5.21
Date: Mon, 23 Aug 2021 15:32:47 +0000
Message-ID: <135454.patch.411b09c37a73@nixpkgs.nixlore.dev>
In-Reply-To: <135454@nixpkgs.nixlore.dev>
References: <135454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135454/commits/411b09c37a73a5016a5174356b077eccf8b012e9
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vladimir Ctibor <vladimir.ctibor@gmail.com>
---
 .../compilers/kotlin-native/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/compilers/kotlin-native/default.nix

diff --git a/pkgs/development/compilers/kotlin-native/default.nix b/pkgs/development/compilers/kotlin-native/default.nix
new file mode 100644
index 000000000000..795d56624417
--- /dev/null
+++ b/pkgs/development/compilers/kotlin-native/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, makeWrapper, jre }:
+
+stdenv.mkDerivation rec {
+  pname = "kotlin-native";
+  version = "1.5.21";
+
+  src = fetchurl {
+    url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-native-linux-${version}.tar.gz";
+    hash = "sha256-+j3+ycEXEcK3E6FIK8xFEbuPc/GC8Sqn2FiUP28IQ5c=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ] ;
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out
+
+    wrapProgram $out/bin/run_konan --prefix PATH ":" ${lib.makeBinPath [ jre ]}
+  '';
+
+  meta = with lib; {
+    description = "An LLVM backend for the Kotlin compiler";
+    longDescription = ''
+      Kotlin/Native is an LLVM backend for the Kotlin compiler, runtime
+      implementation, and native code generation facility using the LLVM
+      toolchain.
+    '';
+    homepage = "https://kotlinlang.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ malvo ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d712a3ddbdf4..21c9d992284d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11802,6 +11802,8 @@ with pkgs;
 
   kotlin = callPackage ../development/compilers/kotlin { };
 
+  kotlin-native = callPackage ../development/compilers/kotlin-native { };
+
   lazarus = callPackage ../development/compilers/fpc/lazarus.nix {
     fpc = fpc;
   };
