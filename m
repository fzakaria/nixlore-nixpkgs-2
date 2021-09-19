From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] camlboot: init
Date: Sun, 19 Sep 2021 11:11:28 +0000
Message-ID: <138519.patch.d6178b0465af@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519/commits/d6178b0465afb0ceb08db0e94b32b7ca7bee40e4
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/camlboot.nix | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/compilers/ocaml/camlboot.nix

diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
new file mode 100644
index 000000000000..07182aba18fc
--- /dev/null
+++ b/pkgs/development/compilers/ocaml/camlboot.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, guile
+}:
+
+stdenv.mkDerivation rec {
+  pname = "camlboot";
+  version = "unstable-2021-09-08";
+
+  src = fetchFromGitHub {
+    owner = "ekdohibs";
+    repo = "camlboot";
+    rev = "b103dc52411d94c8df69bc8b7915dd43aa40f8e8";
+    sha256 = "JFj9C1HqHpUgbq6cFvIfd6mOPy67s2C9ZPWMqsrB4d0=";
+    fetchSubmodules = true;
+  };
+
+  depsBuildBuild = [ guile ];
+
+  patchPhase = ''
+    runHook prePatch
+    patchShebangs \
+      compile_ocamlc.sh \
+      compile_stdlib.sh \
+      miniml/interp/cvt_emit.sh \
+      miniml/interp/depend.sh \
+      miniml/interp/genfileopt.sh \
+      miniml/interp/interp \
+      miniml/interp/interp.opt \
+      miniml/interp/lex.sh \
+      miniml/interp/make_opcodes.sh \
+      timed.sh
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    make -j$NIX_BUILD_CORES _boot/ocamlc
+    make -j$NIX_BUILD_CORES fullboot
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r . $out
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Bootstrap of the OCaml compiler.";
+    homepage = "https://github.com/Ekdohibs/camlboot";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pnmadelaine r-burns ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b32996992937..66d31f511fc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12181,6 +12181,8 @@ with pkgs;
   ocaml-ng = callPackage ./ocaml-packages.nix { };
   ocaml = ocamlPackages.ocaml;
 
+  camlboot = callPackage ../development/compilers/ocaml/camlboot.nix { };
+
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
