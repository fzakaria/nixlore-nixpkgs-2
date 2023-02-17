From: "0poss" <brnnrlxndr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Added libTriton DBA engine
Date: Fri, 17 Feb 2023 11:39:08 +0000
Message-ID: <216783.patch.ddfc3c806639@nixpkgs.nixlore.dev>
In-Reply-To: <216783@nixpkgs.nixlore.dev>
References: <216783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216783/commits/ddfc3c8066395af289e6ac9cca302885ecaa4964
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../libraries/libtriton/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/libraries/libtriton/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6b73c678bc52..c8d53a073fa4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -161,6 +161,12 @@
     githubId = 12578560;
     name = "Quinn Bohner";
   };
+  oposs = {
+    email = "nixos.yui3n@simplelogin.com";
+    github = "0poss";
+    githubId = 67114640;
+    name = "Alexandre Brenner";
+  };
   a1russell = {
     email = "adamlr6+pub@gmail.com";
     github = "a1russell";
diff --git a/pkgs/development/libraries/libtriton/default.nix b/pkgs/development/libraries/libtriton/default.nix
new file mode 100644
index 000000000000..47e9ff030a8e
--- /dev/null
+++ b/pkgs/development/libraries/libtriton/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitHub
+, python3
+, boost
+, capstone
+, z3
+, llvm
+, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "libtriton";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "JonathanSalwan";
+    repo = "Triton";
+    rev = "v${version}";
+    sha256 = "sha256-97I38cW9VEAUmWOMMk6xRFA+u2uDf2TIgHz25CxB9h8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ python3 boost capstone z3 llvm ];
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DLLVM_INTERFACE=ON"
+  ];
+
+  installPhase = ''
+    mkdir $out/
+    cp src/libtriton/libtriton.so $out
+
+    mkdir -p $py/${python3.sitePackages}
+    cp src/libtriton/triton.so $py/${python3.sitePackages}
+  '';
+
+  outputs = [ "out" "py" ];
+
+  meta = with lib; {
+    description = "Triton is a dynamic binary analysis library. Build your own program analysis tools, automate your reverse engineering, perform software verification or just emulate code.";
+    homepage = "https://triton-library.github.io/";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ oposs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 561df7c4bea7..5fdba1412cfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36244,6 +36244,8 @@ with pkgs;
 
   ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };
 
+  libtriton = callPackage ../development/libraries/libtriton { };
+
   root = callPackage ../applications/science/misc/root {
     python = python3;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86e5938f5bab..b21c29cfb148 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12210,6 +12210,10 @@ self: super: with self; {
     inherit python;
   })).python;
 
+  libtriton = (toPythonModule (pkgs.libtriton.override {
+    python3 = python;
+  })).py;
+
   zadnegoale = callPackage ../development/python-modules/zadnegoale { };
 
   zake = callPackage ../development/python-modules/zake { };
