From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chprog: init at unstable-2021-08-20
Date: Fri, 21 Apr 2023 20:12:43 +0000
Message-ID: <227494.patch.73174762376e@nixpkgs.nixlore.dev>
In-Reply-To: <227494@nixpkgs.nixlore.dev>
References: <227494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227494/commits/73174762376e430a296526eee76de740dd80e1eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds `chprog`, which is a tool usesd to update the
internal firmware in the very popular ch55x line of USB-to-serial
adapters.

The Tillitis TKEY-1 contains one of these chips internally; it
translates between USB-C and the FPGA's UART pins.
---
 pkgs/misc/chprog/default.nix    | 43 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/misc/chprog/default.nix

diff --git a/pkgs/misc/chprog/default.nix b/pkgs/misc/chprog/default.nix
new file mode 100644
index 000000000000..dbedf8a9679e
--- /dev/null
+++ b/pkgs/misc/chprog/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libusb1
+}:
+
+stdenv.mkDerivation {
+  pname = "chprog";
+  version = "unstable-2021-08-20";
+
+  src = fetchFromGitHub {
+    owner = "ole00";
+    repo = "chprog";
+    rev = "2cf896831d98b25b401dc0ded8e52fd0b1a6c695";
+    hash = "sha256-JZ0F9UXoWxHN3CSxPrUoYfKM+GEubthojgSRHXn3Gdw=";
+  };
+
+  postPatch = ''
+    substituteInPlace build_linux.sh --replace gcc '$CC'
+  '';
+
+  buildInputs = [
+    libusb1
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    sh ./build_linux.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv chprog $out/bin/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tool to load firmware into ch55xx USB-to-Serial adapters";
+    homepage = "https://github.com/ole00/chprog";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ab827314ee8..1adc048124d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39731,6 +39731,8 @@ with pkgs;
     python = python3;
   };
 
+  chprog = callPackage ../misc/chprog { };
+
   phonetisaurus = callPackage ../development/libraries/phonetisaurus {
     # https://github.com/AdolfVonKleist/Phonetisaurus/issues/70
     openfst = openfst.overrideAttrs (_: rec {
