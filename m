From: "Austin Harris" <mail@austin-harris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gem5: init at version 22.1.0.0
Date: Mon, 03 Jul 2023 20:56:02 +0000
Message-ID: <241346.patch.39f17daaca35@nixpkgs.nixlore.dev>
In-Reply-To: <241346@nixpkgs.nixlore.dev>
References: <241346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241346/commits/39f17daaca3557b2146c6971ae15718a053ba4ac
X-GitHub-Login: austinharris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gem5 (https://gem5.org), a simulator for computer architecture research.
---
 .../computer-architecture/gem5/default.nix    | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/applications/science/computer-architecture/gem5/default.nix

diff --git a/pkgs/applications/science/computer-architecture/gem5/default.nix b/pkgs/applications/science/computer-architecture/gem5/default.nix
new file mode 100644
index 000000000000..45a338d0aab5
--- /dev/null
+++ b/pkgs/applications/science/computer-architecture/gem5/default.nix
@@ -0,0 +1,67 @@
+{ stdenv, lib, pkgs, fetchFromGitHub
+, build_variant ? "opt"
+, isas ? [ "X86" "ARM" "RISCV" ]
+}:
+stdenv.mkDerivation rec {
+  pname = "gem5";
+  version = "22.1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gem5";
+    repo = "gem5";
+    rev = "v${version}";
+    sha256 = "sha256-Yxag8emR6hf7oX4GAtQi/YYcKrpXicUoQg5+rjKyjc0=";
+  };
+
+  nativeBuildInputs = [pkgs.scons];
+
+  buildInputs = with pkgs;[
+    doxygen
+    git
+    gnum4
+    gperftools
+    hdf5-cpp
+    libpng
+    ncurses
+    pcre
+    pkg-config
+    protobuf
+    (python3.withPackages (ps: with ps; [
+      pip
+      pydot
+      virtualenv
+    ]))
+    scons
+    zlib
+  ];
+
+  sconsFlags = builtins.map (arch: "build/${arch}/gem5.${build_variant}") isas;
+
+  enableParallelBuilding = true;
+
+  patchPhase = ''
+    patchShebangs util/cpt_upgrader.py
+  '';
+
+  # Fix build error due to 0 shell width
+  configurePhase = ''
+    export COLUMNS=80
+  '';
+
+  installPhase = ''
+    for isa in ${builtins.concatStringsSep " " isas}; do
+      mkdir -p $out/bin
+      cp build/$isa/gem5.${build_variant} $out/bin/gem5_$isa.${build_variant}
+    done
+  '';
+
+  meta = {
+    description = "The gem5 simulator is a modular platform for computer-system
+    architecture research, encompassing system-level architecture as well as
+    processor microarchitecture";
+    homepage = "https://www.gem5.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [aharris];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 349ba804223e..c6a1cba4cf40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38949,6 +38949,8 @@ with pkgs;
     guile = guile_2_0;
   };
 
+  gem5 = callPackage ../applications/science/computer-architecture/gem5 { };
+
   gerbv = callPackage ../applications/science/electronics/gerbv {
     cairo = cairo.override { x11Support = true; };
   };
