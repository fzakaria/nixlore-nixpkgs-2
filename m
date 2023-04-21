From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tillitis-gateware: init at 23.03.1
Date: Fri, 21 Apr 2023 07:30:00 +0000
Message-ID: <227404.patch.11a5f9145b1e@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/11a5f9145b1e0d24c7085f4e6d2308cafb466f21
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tillitis/gateware.nix | 54 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/misc/tillitis/gateware.nix

diff --git a/pkgs/misc/tillitis/gateware.nix b/pkgs/misc/tillitis/gateware.nix
new file mode 100644
index 000000000000..bfaccba98f39
--- /dev/null
+++ b/pkgs/misc/tillitis/gateware.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, callPackage
+
+# Gateware compilation/synthesis tools
+, yosys
+, nextpnr
+, icestorm  # for icebram
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tillitis-key1-gateware";
+  inherit (finalAttrs.src.passthru) version;
+
+  src = callPackage ./src.nix { };
+
+  sourceRoot = "source/hw/application_fpga";
+
+  nativeBuildInputs = [
+    yosys
+  ];
+
+  buildInputs = [
+    nextpnr
+    icestorm
+  ];
+
+  enableParallelBuilding = true;
+
+  # TODO: udev rules for `1207:8887 Tillitis MTA1-USB-V1`
+  # `make secret` runs `../tools/tpt/tpt.py` -- this generates your unique device secret
+  # `make prog_flash` runs `tillitis-iceprog application_fpga.bin`
+
+  makeFlags = [
+    #"application_fpga.bin" # combined firmware+gateware
+    "application_fpga.asc" # gateware
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp application_fpga.asc $out/
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  meta = import ./meta.nix { inherit lib; } // {
+    description = "Tillitis Key1 FPGA Gateware";
+  };
+})
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index baea80aed25f..555dc7427448 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39751,6 +39751,7 @@ with pkgs;
   };
 
   tillitis-firmware-softcpu = callPackage ../misc/tillitis/firmware-softcpu.nix { };
+  tillitis-gateware = callPackage ../misc/tillitis/gateware.nix { };
 
   duti = callPackage ../os-specific/darwin/duti {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
