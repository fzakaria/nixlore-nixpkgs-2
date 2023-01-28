From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] sail-riscv-*: init at 0.5
Date: Sat, 28 Jan 2023 20:34:02 +0000
Message-ID: <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222/commits/5084ca9d5bcefbaf7c80a649cddce9d2039e0063
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/sail-riscv/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 +++-
 2 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/virtualization/sail-riscv/default.nix

diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
new file mode 100644
index 000000000000..dd80c9dc4152
--- /dev/null
+++ b/pkgs/applications/virtualization/sail-riscv/default.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, fetchFromGitHub
+
+, arch
+
+, ocamlPackages
+, ncurses
+, ocaml
+, zlib
+, z3
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "sail-riscv";
+  version = "0.5";
+
+  nativeBuildInputs = with ocamlPackages; [ sail ocamlbuild findlib ncurses ocaml zlib.dev z3 ];
+
+  src = fetchFromGitHub {
+    owner = "riscv";
+    repo = pname;
+    rev = version;
+    hash = "sha256-7PZNNUMaCZEBf0lOCqkquewRgZPooBOjIbGF7JlLnEo=";
+  };
+
+  ARCH = arch;
+
+  outputs = [ "out" "ocaml_emu" "isabelle_model" "coq_model" "hol4_model" ];
+
+  preConfigure = "sed 's/^SAIL:=$(/SAIL:=sail #/' -i Makefile";
+
+  SAIL_DIR = "${ocamlPackages.sail}/share/sail";
+  SAIL = "sail";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp c_emulator/riscv_sim_${arch} $out/bin
+    mkdir -p $ocaml_emu/bin
+    cp ocaml_emulator/riscv_ocaml_sim_${arch} $ocaml_emu/bin
+    cp -r generated_definitions/coq/ $coq_model
+    cp -r generated_definitions/isabelle/ $isabelle_model
+    cp -r generated_definitions/hol4/ $hol4_model
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 185916a11bc8..c2d81ef130fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32129,7 +32129,7 @@ with pkgs;
 
   eiskaltdcpp = libsForQt5.callPackage ../applications/networking/p2p/eiskaltdcpp { };
 
-  qdirstat = libsForQt5.callPackage ../applications/misc/qdirstat {};
+  qdirstat = libsForQt5.callPackage ../applications/misc/qdirstat { };
 
   qemu = callPackage ../applications/virtualization/qemu {
     inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Hypervisor vmnet;
@@ -37859,6 +37859,14 @@ with pkgs;
 
   sailsd = callPackage ../misc/sailsd { };
 
+  sail-riscv-rv32 = callPackage ../applications/virtualization/sail-riscv {
+    arch = "RV32";
+  };
+
+  sail-riscv-rv64 = callPackage ../applications/virtualization/sail-riscv {
+    arch = "RV64";
+  };
+
   shc = callPackage ../tools/security/shc { };
 
   shellz = callPackage ../tools/security/shellz { };
