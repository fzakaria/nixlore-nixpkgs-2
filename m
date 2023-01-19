From: "Derek LaHousse" <derek@seaofdirac.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] package mox-boot-builder for espressobin firmware
Date: Thu, 19 Jan 2023 23:13:58 +0000
Message-ID: <211673.patch.864049c858bc@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673/commits/864049c858bcd00f0eda0947f4c0e80ec8766a66
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/mox-boot-builder/default.nix | 46 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/misc/mox-boot-builder/default.nix

diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
new file mode 100644
index 000000000000..01ee14d4635d
--- /dev/null
+++ b/pkgs/misc/mox-boot-builder/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchgit
+, buildPackages
+, pkgsCross
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mox-boot-builder";
+  version = "v2022.08.30";
+  src = fetchgit {
+    url = "https://gitlab.nic.cz/turris/mox-boot-builder.git";
+    rev = "0290b2cd9e14041ef7bcd267840f30d6c0a92ceb";
+    hash = "sha256-ZlbgJj/KgiDcF7Jl+wdNJi7iSivBIGF0W1qbrcIWBvk=";
+    fetchSubmodules = false;
+  };
+
+  installDir = "$out";
+
+  nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
+
+  makeFlags = [
+    "CROSS_CM3=${buildPackages.gcc-arm-embedded}/bin/arm-none-eabi-"
+    "wtmi_app.bin"
+  ];
+
+  filesToInstall = ["wtmi_app.bin"];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p ${installDir}
+    cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
+
+    runHook postInstall
+  '';
+  meta = with lib; {
+    description = "BL32 firmware for A3700 SOCs";
+    longDescription = ''
+        This package contains firmware source code for a3700 chips by Marvell
+    '';
+    license = licenses.unfreeRedistributableFirmware;
+    maintainers = [];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc604ffd5989..f3964f7b6603 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38691,4 +38691,6 @@ with pkgs;
   tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
 
   resgate = callPackage ../servers/resgate { };
+
+  mox-boot-builder = callPackage ../misc/mox-boot-builder { };
 }
