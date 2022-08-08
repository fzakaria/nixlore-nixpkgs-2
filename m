From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surelog: init at 1.35
Date: Mon, 08 Aug 2022 05:01:18 +0000
Message-ID: <185626.patch.4c24ca0eb910@nixpkgs.nixlore.dev>
In-Reply-To: <185626@nixpkgs.nixlore.dev>
References: <185626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185626/commits/4c24ca0eb910217f24a10c820cec3ec74085dbf6
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surelog is a SystemVerilog 2017 Pre-processor, Parser,
Elaborator, and UHDM Compiler.

It is used to parse the hardware description language
SystemVerilog and provide an intermediate format (UHDM) that
then can be used in other tools that need SystemVerilog
support for FPGAs and ASICs.

Signed-off-by: Henner Zeller <h.zeller@acm.org>
---
 .../development/compilers/surelog/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/compilers/surelog/default.nix

diff --git a/pkgs/development/compilers/surelog/default.nix b/pkgs/development/compilers/surelog/default.nix
new file mode 100644
index 000000000000..cc772d199881
--- /dev/null
+++ b/pkgs/development/compilers/surelog/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, python310Packages
+, jdk11
+, libunwind
+, libuuid
+, gperftools
+}:
+
+stdenv.mkDerivation rec {
+  pname = "surelog";
+  version = "1.35";
+
+  src = fetchFromGitHub {
+    owner = "chipsalliance";
+    repo = "Surelog";
+    rev = "b2e6116912c4de39fdcdcb753695fd5b0481b2cb";
+    hash = "sha256-2ktVE3XHV4+KEe7AtvqqpJKnpi1Pvwnt13t8MeL/g9Q=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    libunwind
+    libuuid
+    gperftools                # tcmalloc for more performant parsing
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    jdk11                     # For antlr grammar code generation
+    python310Packages.python  # For various surelog/UHDM code generation
+    python310Packages.orderedmultidict
+    python310Packages.psutil
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    make -j $NIX_BUILD_CORES UnitTests
+    ctest --output-on-failure
+    runHook postCheck
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/chipsalliance/Surelog";
+    description = "SystemVerilog 2017 Pre-processor, Parser, Elaborator, UHDM Compiler";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ hzeller ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cf743a4a780..e152a9b867d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30772,6 +30772,8 @@ with pkgs;
 
   subunit = callPackage ../development/libraries/subunit { };
 
+  surelog = callPackage ../development/compilers/surelog { };
+
   surf = callPackage ../applications/networking/browsers/surf { gtk = gtk2; };
 
   surge = callPackage ../applications/audio/surge {
