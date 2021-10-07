From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camlboot: init
Date: Thu, 07 Oct 2021 21:15:13 +0000
Message-ID: <140900.patch.18b77f44753e@nixpkgs.nixlore.dev>
In-Reply-To: <140900@nixpkgs.nixlore.dev>
References: <140900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140900/commits/18b77f44753e37e199fa58aa94ee601877ed8f83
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
index 4e2be042f69b..b12bb42af3de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12362,6 +12362,8 @@ with pkgs;
   ocaml-ng = callPackage ./ocaml-packages.nix { };
   ocaml = ocamlPackages.ocaml;
 
+  camlboot = callPackage ../development/compilers/ocaml/camlboot.nix { };
+
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
